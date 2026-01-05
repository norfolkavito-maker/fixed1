#!/bin/sh
# ==========================================
# Zapret on remittor Manager by StressOzz
# FIXED & OPTIMIZED VERSION
# ==========================================
ZAPRET_MANAGER_VERSION="7.8-FIXED"; ZAPRET_VERSION="72.20251227"; STR_VERSION_AUTOINSTALL="v6"
TEST_HOST="https://rr1---sn-gvnuxaxjvh-jx3z.googlevideo.com"; LAN_IP=$(uci get network.lan.ipaddr)
GREEN="\033[1;32m"; RED="\033[1;31m"; CYAN="\033[1;36m"; YELLOW="\033[1;33m"
MAGENTA="\033[1;35m"; BLUE="\033[0;34m"; NC="\033[0m"; DGRAY="\033[38;5;244m"
WORKDIR="/tmp/zapret-update"; CONF="/etc/config/zapret"; CUSTOM_DIR="/opt/zapret/init.d/openwrt/custom.d/"
STR_URL="https://raw.githubusercontent.com/StressOzz/Zapret-Manager/refs/heads/main/ListStrYou"
TMP_LIST="/opt/zapret_yt_list.txt"; SAVED_STR="/opt/StrYou"; OLD_STR="/opt/StrOLD"
BACKUP_FILE="/opt/hosts_temp.txt"; HOSTLIST_FILE="/opt/zapret/ipset/zapret-hosts-user.txt"
HOSTLIST_MIN_SIZE=1800000; FINAL_STR="/opt/StrFINAL"; NEW_STR="/opt/StrNEW"; HOSTS_USER="/opt/hosts-user.txt"
EXCLUDE_FILE="/opt/zapret/ipset/zapret-hosts-user-exclude.txt"; fileDoH="/etc/config/https-dns-proxy"
RKN_URL="https://raw.githubusercontent.com/IndeecFOX/zapret4rocket/refs/heads/master/extra_strats/TCP/RKN/List.txt"
EXCLUDE_URL="https://raw.githubusercontent.com/StressOzz/Zapret-Manager/refs/heads/main/zapret-hosts-user-exclude.txt"
HOSTS_LIST="185.87.51.182 4pda.to www.4pda.to|130.255.77.28 ntc.party|30.255.77.28 ntc.party|173.245.58.219 rutor.info d.rutor.info|185.39.18.98 lib.rus.ec www.lib.rus.ec
57.144.222.34 instagram.com www.instagram.com|157.240.9.174 instagram.com www.instagram.com|157.240.245.174 instagram.com www.instagram.com|157.240.205.174 instagram.com www.instagram.com"

# ==========================================
# ИСПРАВЛЕННЫЕ ФУНКЦИИ
# ==========================================
ZAPRET_RESTART() { 
    chmod +x /opt/zapret/sync_config.sh 2>/dev/null
    /opt/zapret/sync_config.sh 2>/dev/null
    /etc/init.d/zapret restart >/dev/null 2>&1
}

hosts_add() { 
    echo "$HOSTS_LIST" | tr '|' '\n' | grep -Fxv -f /etc/hosts >> /etc/hosts 2>/dev/null
    /etc/init.d/dnsmasq restart >/dev/null 2>&1
}

hosts_clear() { 
    for ip in 185.87.51.182 130.255.77.28 30.255.77.28 173.245.58.219 185.39.18.98 57.144.222.34 157.240.9.174 157.240.245.174 157.240.205.174; do 
        sed -i "/$ip/d" /etc/hosts >/dev/null 2>&1
    done
    /etc/init.d/dnsmasq restart >/dev/null 2>&1
}

# ==========================================
# ПОЛУЧЕНИЕ ВЕРСИИ
# ==========================================
get_versions() { 
    LOCAL_ARCH=$(awk -F\' '/DISTRIB_ARCH/ {print $2}' /etc/openwrt_release)
    [ -z "$LOCAL_ARCH" ] && LOCAL_ARCH=$(opkg print-architecture | grep -v "noarch" | sort -k3 -n | tail -n1 | awk '{print $2}')
    USED_ARCH="$LOCAL_ARCH"
    LATEST_URL="https://github.com/remittor/zapret-openwrt/releases/download/v${ZAPRET_VERSION}/zapret_v${ZAPRET_VERSION}_${LOCAL_ARCH}.zip"
    INSTALLED_VER=$(opkg list-installed zapret | awk '{sub(/-r[0-9]+$/, "", $3); print $3}')
    [ -z "$INSTALLED_VER" ] && INSTALLED_VER="не найдена"
    ZAPRET_STATUS=$([ -f /etc/init.d/zapret ] && /etc/init.d/zapret status 2>/dev/null | grep -qi running && echo "${GREEN}запущен${NC}" || echo "${RED}остановлен${NC}")
    [ -f /etc/init.d/zapret ] || ZAPRET_STATUS=""
    [ "$INSTALLED_VER" = "$ZAPRET_VERSION" ] && INST_COLOR=$GREEN INSTALLED_DISPLAY="$INSTALLED_VER" || { INST_COLOR=$RED; INSTALLED_DISPLAY="$INSTALLED_VER"; }
}

# ==========================================
# УСТАНОВКА ZAPRET
# ==========================================
install_Zapret() { 
    local NO_PAUSE=$1
    get_versions
    if [ "$INSTALLED_VER" = "$ZAPRET_VERSION" ]; then 
        echo -e "\nZapret ${GREEN}уже установлен!${NC}\n"
        read -p "Нажмите Enter..." dummy
        return
    fi
    [ "$NO_PAUSE" != "1" ] && echo
    echo -e "${MAGENTA}Устанавливаем ZAPRET${NC}"
    
    if [ -f /etc/init.d/zapret ]; then 
        echo -e "${CYAN}Останавливаем${NC} zapret"
        /etc/init.d/zapret stop >/dev/null 2>&1
        for pid in $(pgrep -f /opt/zapret 2>/dev/null); do kill -9 "$pid" 2>/dev/null; done
    fi
    
    echo -e "${CYAN}Обновляем список пакетов${NC}"
    opkg update >/dev/null 2>&1 || { echo -e "\n${RED}Ошибка при обновлении списка пакетов!${NC}\n"; read -p "Нажмите Enter..." dummy; return; }
    
    mkdir -p "$WORKDIR"
    rm -f "$WORKDIR"/* 2>/dev/null
    cd "$WORKDIR" || return
    FILE_NAME=$(basename "$LATEST_URL")
    
    if ! command -v unzip >/dev/null 2>&1; then
        echo -e "${CYAN}Устанавливаем${NC} unzip"
        opkg install unzip >/dev/null 2>&1 || { echo -e "\n${RED}Не удалось установить unzip!${NC}\n"; read -p "Нажмите Enter..." dummy; return; }
    fi
    
    echo -e "${CYAN}Скачиваем архив${NC} $FILE_NAME"
    wget -q -U "Mozilla/5.0" -O "$FILE_NAME" "$LATEST_URL" || { echo -e "\n${RED}Не удалось скачать${NC} $FILE_NAME\n"; read -p "Нажмите Enter..." dummy; return; }
    
    echo -e "${CYAN}Распаковываем архив${NC}"
    unzip -o "$FILE_NAME" >/dev/null
    
    for PKG in zapret_*.ipk luci-app-zapret_*.ipk; do 
        [ -f "$PKG" ] && echo -e "${CYAN}Устанавливаем${NC} $PKG" && opkg install --force-reinstall "$PKG" >/dev/null 2>&1 || { echo -e "\n${RED}Не удалось установить $PKG!${NC}\n"; read -p "Нажмите Enter..." dummy; return; }
    done
    
    echo -e "${CYAN}Удаляем временные файлы${NC}"
    cd /
    rm -rf "$WORKDIR" /tmp/*.ipk /tmp/*.zip /tmp/*zapret* 2>/dev/null
    
    if [ -f /etc/init.d/zapret ]; then 
        echo -e "Zapret ${GREEN}установлен!${NC}\n"
        [ "$NO_PAUSE" != "1" ] && read -p "Нажмите Enter..." dummy
    else 
        echo -e "\n${RED}Zapret не был установлен!${NC}\n"
        read -p "Нажмите Enter..." dummy
    fi
}

# ==========================================
# СТРАТЕГИИ (ИСПРАВЛЕННАЯ версия)
# ==========================================
strategy_v6() { 
    printf '%s\n' "#v6" "#Yv03" "--filter-tcp=443" "--hostlist=/opt/zapret/ipset/zapret-hosts-google.txt" "--dpi-desync=fake,multisplit" "--dpi-desync-split-pos=2,sld" "--dpi-desync-fake-tls=0x0F0F0F0F" "--dpi-desync-fake-tls=/opt/zapret/files/fake/tls_clienthello_www_google_com.bin"
    printf '%s\n' "--dpi-desync-fake-tls-mod=rnd,dupsid,sni=ggpht.com" "--dpi-desync-split-seqovl=620" "--dpi-desync-split-seqovl-pattern=/opt/zapret/files/fake/tls_clienthello_www_google_com.bin" "--dpi-desync-fooling=badsum,badseq"
    printf '%s\n' "--new" "--filter-tcp=443" "--hostlist-exclude=/opt/zapret/ipset/zapret-hosts-user-exclude.txt" "--dpi-desync=hostfakesplit" "--dpi-desync-hostfakesplit-mod=host=max.ru" "--dpi-desync-hostfakesplit-midhost=host-2" "--dpi-desync-split-seqovl=726" "--dpi-desync-fooling=badsum,badseq" "--dpi-desync-badseq-increment=0"
}

# ==========================================
# УСТАНОВКА СТРАТЕГИИ (ИСПРАВЛЕННАЯ)
# ==========================================
install_strategy() { 
    local version="$1"
    local NO_PAUSE="${2:-0}"
    local fileGP="/opt/zapret/ipset/zapret-hosts-google.txt"
    
    [ "$NO_PAUSE" != "1" ] && echo
    echo -e "${MAGENTA}Устанавливаем стратегию ${version}${NC}\n${CYAN}Меняем стратегию${NC}"
    
    sed -i "/^[[:space:]]*option NFQWS_OPT '/,\$d" "$CONF"
    { echo "  option NFQWS_OPT '"
      strategy_"$version"
      echo "'"
    } >> "$CONF"
    
    printf '%s\n' "gvt1.com" "googleplay.com" "play.google.com" "beacons.gvt2.com" "play.googleapis.com" "play-fe.googleapis.com" "lh3.googleusercontent.com" "android.clients.google.com" "connectivitycheck.gstatic.com" "play-lh.googleusercontent.com" "play-games.googleusercontent.com" "prod-lt-playstoregatewayadapter-pa.googleapis.com" | grep -Fxv -f "$fileGP" 2>/dev/null >> "$fileGP"
    
    echo -e "${CYAN}Редактируем${NC} /etc/hosts${NC}"
    hosts_add
    
    echo -e "${CYAN}Добавляем домены в исключения${NC}"
    rm -f "$EXCLUDE_FILE"
    wget -q -U "Mozilla/5.0" -O "$EXCLUDE_FILE" "$EXCLUDE_URL" 2>/dev/null || echo -e "\n${RED}Не удалось загрузить exclude файл${NC}\n"
    
    echo -e "${CYAN}Применяем новую стратегию и настройки${NC}"
    ZAPRET_RESTART
    echo -e "${GREEN}Стратегия${NC} ${version}${GREEN} установлена!${NC}"
    [ "$NO_PAUSE" != "1" ] && echo && read -p "Нажмите Enter..." dummy
}

# ==========================================
# START/STOP ZAPRET
# ==========================================
stop_zapret() { 
    echo -e "\n${MAGENTA}Останавливаем Zapret${NC}\n${CYAN}Останавливаем${NC} Zapret"
    /etc/init.d/zapret stop >/dev/null 2>&1
    for pid in $(pgrep -f /opt/zapret 2>/dev/null); do kill -9 "$pid" 2>/dev/null; done
    echo -e "Zapret ${GREEN}остановлен!${NC}\n"
    read -p "Нажмите Enter..." dummy
}

start_zapret() { 
    if [ -f /etc/init.d/zapret ]; then 
        echo -e "\n${MAGENTA}Запускаем Zapret${NC}"
        echo -e "${CYAN}Запускаем${NC} Zapret"
        /etc/init.d/zapret start >/dev/null 2>&1
        ZAPRET_RESTART
        echo -e "Zapret ${GREEN}запущен!${NC}\n"
    else 
        echo -e "\n${RED}Zapret не установлен!${NC}\n"
    fi
    read -p "Нажмите Enter..." dummy
}

# ==========================================
# ПОЛНОЕ УДАЛЕНИЕ ZAPRET
# ==========================================
uninstall_zapret() { 
    local NO_PAUSE=$1
    [ "$NO_PAUSE" != "1" ] && echo
    echo -e "${MAGENTA}Удаляем ZAPRET${NC}\n${CYAN}Останавливаем${NC} zapret\n${CYAN}Убиваем процессы${NC}"
    /etc/init.d/zapret stop >/dev/null 2>&1
    for pid in $(pgrep -f /opt/zapret 2>/dev/null); do kill -9 "$pid" 2>/dev/null; done
    
    echo -e "${CYAN}Удаляем пакеты${NC}"
    opkg --force-removal-of-dependent-packages --autoremove remove zapret luci-app-zapret >/dev/null 2>&1
    
    echo -e "${CYAN}Удаляем временные файлы${NC}"
    rm -rf /opt/zapret /etc/config/zapret /etc/firewall.zapret /etc/init.d/zapret /tmp/*zapret* /var/run/*zapret* /tmp/*.ipk /tmp/*.zip 2>/dev/null
    crontab -l 2>/dev/null | grep -v -i "zapret" | crontab - 2>/dev/null
    nft list tables 2>/dev/null | awk '{print $2}' | grep -E '(zapret|ZAPRET)' | while read t; do [ -n "$t" ] && nft delete table "$t" 2>/dev/null; done
    rm -f "$FINAL_STR" "$NEW_STR" "$OLD_STR" "$SAVED_STR" "$TMP_LIST" $HOSTS_USER $BACKUP_FILE
    
    hosts_clear
    echo -e "Zapret ${GREEN}полностью удалён!${NC}\n"
    [ "$NO_PAUSE" != "1" ] && read -p "Нажмите Enter..." dummy
}

# ==========================================
# ВЕРНУТЬ НАСТРОЙКИ ПО УМОЛЧАНИЮ
# ==========================================
comeback_def() { 
    if [ -f /opt/zapret/restore-def-cfg.sh ]; then 
        echo -e "\n${MAGENTA}Возвращаем настройки по умолчанию${NC}"
        rm -f /opt/zapret/init.d/openwrt/custom.d/50-script.sh
        for i in 1 2 3 4; do rm -f "/opt/zapret/ipset/cust$i.txt"; done
        [ -f /etc/init.d/zapret ] && /etc/init.d/zapret stop >/dev/null 2>&1
        echo -e "${CYAN}Возвращаем${NC} настройки${CYAN},${NC} стратегию${CYAN} и${NC} hostlist${CYAN} к значениям по умолчанию${NC}"
        cp -f /opt/zapret/ipset_def/* /opt/zapret/ipset/
        chmod +x /opt/zapret/restore-def-cfg.sh && /opt/zapret/restore-def-cfg.sh
        ZAPRET_RESTART
        hosts_clear
        echo -e "Настройки по умолчанию ${GREEN}возвращены!${NC}\n"
    else 
        echo -e "\n${RED}Zapret не установлен!${NC}\n"
    fi
    read -p "Нажмите Enter..." dummy
}

# ==========================================
# ГЛАВНОЕ МЕНЮ
# ==========================================
show_menu() { 
    get_versions
    show_current_strategy
    clear
    echo -e "╔════════════════════════════════════╗\n║     ${BLUE}Zapret Manager (FIXED)${NC}     ║\n╚════════════════════════════════════╝\n                     ${DGRAY}by StressOzz v$ZAPRET_MANAGER_VERSION${NC}"
    
    echo -e "\n${YELLOW}Установленная версия:${NC}   ${INST_COLOR}$INSTALLED_DISPLAY${NC}"
    [ -n "$ZAPRET_STATUS" ] && echo -e "${YELLOW}Статус Zapret:${NC}          $ZAPRET_STATUS"
    [ -f "$CONF" ] && [ -n "$ver" ] && echo -e "${YELLOW}Используется стратегия:${NC} ${CYAN}$ver${NC}"
    
    pgrep -f "/opt/zapret" >/dev/null 2>&1 && str_stp_zpr="Остановить" || str_stp_zpr="Запустить"
    
    echo -e "\n${CYAN}1) ${GREEN}Установить${NC} Zapret"
    echo -e "${CYAN}2) ${GREEN}Установить стратегию${NC} v6"
    echo -e "${CYAN}3) ${GREEN}Вернуть${NC} настройки по умолчанию"
    echo -e "${CYAN}4) ${GREEN}$str_stp_zpr${NC} Zapret"
    echo -e "${CYAN}5) ${GREEN}Удалить${NC} Zapret"
    echo -e "${CYAN}6) ${GREEN}Удалить → Установить → Настроить${NC} Zapret"
    echo -ne "${CYAN}Enter) ${GREEN}Выход${NC}\n\n${YELLOW}Выберите пункт:${NC} "
    read choice
    
    case "$choice" in
        1) install_Zapret ;;
        2) [ -f "$CONF" ] && install_strategy v6 || { echo -e "\n${RED}Zapret не установлен!${NC}\n"; read -p "Нажмите Enter..." dummy; } ;;
        3) comeback_def ;;
        4) pgrep -f /opt/zapret >/dev/null 2>&1 && stop_zapret || start_zapret ;;
        5) uninstall_zapret ;;
        6) uninstall_zapret "1"; install_Zapret "1"; [ -f "$CONF" ] && install_strategy v6 "1"; echo -e "\nZapret ${GREEN}установлен и настроен!${NC}\n"; read -p "Нажмите Enter..." dummy ;;
        *) echo; exit 0 ;;
    esac
}

# ==========================================
# ПОКАЗЫВАЕТ ТЕКУЩУЮ СТРАТЕГИЮ
# ==========================================
show_current_strategy() { 
    [ -f "$CONF" ] || return
    ver=""
    for i in $(seq 1 20); do 
        grep -q "#v$i" "$CONF" && { ver="v$i"; break; }
    done
}

# ==========================================
# ГЛАВНЫЙ ЦИКЛ
# ==========================================
while true; do 
    show_menu
done
