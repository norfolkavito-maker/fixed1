#!/bin/sh
# ==========================================
# MaxOutDPI - Advanced Zapret Manager
# YT/DS+Rocket League Strategy Edition
# EXTENDED DPI CHECKER v2.0
# ==========================================
ZAPRET_MANAGER_VERSION="1.1-MaxOutDPI-Extended"; ZAPRET_VERSION="72.20251227"; STR_VERSION_AUTOINSTALL="v6"
TEST_HOST="https://rr1---sn-gvnuxaxjvh-jx3z.googlevideo.com"; LAN_IP=$(uci get network.lan.ipaddr)
GREEN="\033[1;32m"; RED="\033[1;31m"; CYAN="\033[0;36m"; YELLOW="\033[1;33m"
MAGENTA="\033[1;35m"; BLUE="\033[1;34m"; NC="\033[0m"; DGRAY="\033[0;90m"; ORANGE="\033[1;38;5;208m"
WORKDIR="/tmp/zapret-update"; CONF="/etc/config/zapret"; CUSTOM_DIR="/opt/zapret/init.d/openwrt/custom.d/"
STR_URL="https://raw.githubusercontent.com/StressOzz/Zapret-Manager/refs/heads/main/ListStrYou"
TMP_LIST="/opt/zapret_yt_list.txt"; SAVED_STR="/opt/StrYou"; OLD_STR="/opt/StrOLD"
BACKUP_FILE="/opt/hosts_temp.txt"; HOSTLIST_FILE="/opt/zapret/ipset/zapret-hosts-user.txt"
HOSTLIST_MIN_SIZE=1800000; FINAL_STR="/opt/StrFINAL"; NEW_STR="/opt/StrNEW"; HOSTS_USER="/opt/hosts-user.txt"
EXCLUDE_FILE="/opt/zapret/ipset/zapret-hosts-user-exclude.txt"; fileDoH="/etc/config/https-dns-proxy"
RKN_URL="https://raw.githubusercontent.com/IndeecFOX/zapret4rocket/refs/heads/master/extra_strats/TCP/RKN/List.txt"
EXCLUDE_URL="https://raw.githubusercontent.com/MaxOutDPI/Zapret-Manager/refs/heads/main/zapret-hosts-user-exclude.txt"

# ==========================================
# HOSTS LIST (Youtube, Discord, Steam, Ubisoft, PSN, Twitch, Epic, Aliexpress, OpenWRT)
# ==========================================
HOSTS_LIST="185.87.51.182 4pda.to www.4pda.to|130.255.77.28 ntc.party|30.255.77.28 ntc.party|173.245.58.219 rutor.info d.rutor.info|185.39.18.98 lib.rus.ec www.lib.rus.ec
57.144.222.34 instagram.com www.instagram.com|157.240.9.174 instagram.com www.instagram.com|157.240.245.174 instagram.com www.instagram.com|157.240.205.174 instagram.com www.instagram.com"

# ==========================================
# GOOGLE YOUTUBE DOMAINS (Extended List)
# ==========================================
GOOGLE_DOMAINS="cdn.youtube.com|fonts.googleapis.com|fonts.gstatic.com|ggpht.com|googleapis.com|googleusercontent.com|googlevideo.com|i.ytimg.com|i9.ytimg.com|jnn-pa.googleapis.com|kids.youtube.com|m.youtube.com|manifest.googlevideo.com|music.youtube.com|returnyoutubedislikeapi.com|s.ytimg.com|signaler-pa.youtube.com|studio.youtube.com|tv.youtube.com|wide-youtube.l.google.com|withyoutube.com|youtu.be|youtube.com|youtube.googleapis.com|youtubeeducation.com|youtubeembeddedplayer.googleapis.com|youtubefanfest.com|youtubegaming.com|youtubei.googleapis.com|youtubekids.com|youtubemobilesupport.com|youtube-nocookie.com|youtube-ui.l.google.com|yt.be|yt3.ggpht.com|yt3.googleusercontent.com|yt4.ggpht.com|ytimg.com|ytimg.l.google.com|yting.com|yt-video-upload.l.google.com|youtube.ae|youtube.al|youtube.am|youtube.at|youtube.az|youtube.ba|youtube.be|youtube.bg|youtube.bh|youtube.bo|youtube.by|youtube.ca|youtube.cat|youtube.ch|youtube.cl|youtube.co|youtube.co.ae|youtube.co.at|youtube.co.cr|youtube.co.hu|youtube.co.id|youtube.co.il|youtube.co.in|youtube.co.jp|youtube.co.ke|youtube.co.kr|youtube.co.ma|youtube.co.nz|youtube.co.th|youtube.co.tz|youtube.co.ug|youtube.co.uk|youtube.co.ve|youtube.co.za|youtube.co.zw|youtube.com.ar|youtube.com.au|youtube.com.az|youtube.com.bd|youtube.com.bh|youtube.com.bo|youtube.com.br|youtube.com.by|youtube.com.co|youtube.com.do|youtube.com.ec|youtube.com.ee|youtube.com.eg|youtube.com.es|youtube.com.gh|youtube.com.gr|youtube.com.gt|youtube.com.hk|youtube.com.hn|youtube.com.hr|youtube.com.jm|youtube.com.jo|youtube.com.kw|youtube.com.lb|youtube.com.lv|youtube.com.ly|youtube.com.mk|youtube.com.mt|youtube.com.mx|youtube.com.my|youtube.com.ng|youtube.com.ni|youtube.com.om|youtube.com.pa|youtube.com.pe|youtube.com.ph|youtube.com.pk|youtube.com.pt|youtube.com.py|youtube.com.qa|youtube.com.ro|youtube.com.sa|youtube.com.sg|youtube.com.sv|youtube.com.tn|youtube.com.tr|youtube.com.tw|youtube.com.ua|youtube.com.uy|youtube.com.ve|youtube.cr|youtube.cz|youtube.de|youtube.dk|youtube.ee|youtube.es|youtube.fi|youtube.fr|youtube.ge|youtube.gr|youtube.gt|youtube.hk|youtube.hr|youtube.hu|youtube.ie|youtube.in|youtube.iq|youtube.is|youtube.it|youtube.jo|youtube.jp|youtube.kr|youtube.kz|youtube.la|youtube.lk|youtube.lt|youtube.lu|youtube.lv|youtube.ly|youtube.ma|youtube.md|youtube.me|youtube.mk|youtube.mn|youtube.mx|youtube.my|youtube.ng|youtube.ni|youtube.nl|youtube.no|youtube.pa|youtube.pe|youtube.ph|youtube.pk|youtube.pl|youtube.pr|youtube.pt|youtube.qa|youtube.ro|youtube.rs|youtube.ru|youtube.sa|youtube.se|youtube.sg|youtube.si|youtube.sk|youtube.sn|youtube.soy|youtube.sv|youtube.tn|youtube.tv|youtube.ua|youtube.ug|youtube.uy|youtube.vn|youtubego.co.id|youtubego.co.in|youtubego.com|youtubego.com.br|youtubego.id|youtubego.in|gvt1.com|googleplay.com|play.google.com|beacons.gvt2.com|play.googleapis.com|play-fe.googleapis.com|lh3.googleusercontent.com|android.clients.google.com|connectivitycheck.gstatic.com|play-lh.googleusercontent.com|play-games.googleusercontent.com|prod-lt-playstoregatewayadapter-pa.googleapis.com"

# ==========================================
# ОСНОВНЫЕ ФУНКЦИИ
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
        echo -e "\n${GREEN}✓ Zapret уже установлен!${NC}\n"
        read -p "Нажмите Enter..." dummy
        return
    fi
    [ "$NO_PAUSE" != "1" ] && echo
    echo -e "${ORANGE}▶ Устанавливаем ZAPRET${NC}"
    
    if [ -f /etc/init.d/zapret ]; then 
        echo -e "${CYAN}→ Останавливаем${NC} zapret"
        /etc/init.d/zapret stop >/dev/null 2>&1
        for pid in $(pgrep -f /opt/zapret 2>/dev/null); do kill -9 "$pid" 2>/dev/null; done
    fi
    
    echo -e "${CYAN}→ Обновляем список пакетов${NC}"
    opkg update >/dev/null 2>&1 || { echo -e "\n${RED}✗ Ошибка при обновлении списка пакетов!${NC}\n"; read -p "Нажмите Enter..." dummy; return; }
    
    mkdir -p "$WORKDIR"
    rm -f "$WORKDIR"/* 2>/dev/null
    cd "$WORKDIR" || return
    FILE_NAME=$(basename "$LATEST_URL")
    
    if ! command -v unzip >/dev/null 2>&1; then
        echo -e "${CYAN}→ Устанавливаем${NC} unzip"
        opkg install unzip >/dev/null 2>&1 || { echo -e "\n${RED}✗ Не удалось установить unzip!${NC}\n"; read -p "Нажмите Enter..." dummy; return; }
    fi
    
    echo -e "${CYAN}→ Скачиваем архив${NC} $FILE_NAME"
    wget -q -U "Mozilla/5.0" -O "$FILE_NAME" "$LATEST_URL" || { echo -e "\n${RED}✗ Не удалось скачать${NC} $FILE_NAME\n"; read -p "Нажмите Enter..." dummy; return; }
    
    echo -e "${CYAN}→ Распаковываем архив${NC}"
    unzip -o "$FILE_NAME" >/dev/null
    
    for PKG in zapret_*.ipk luci-app-zapret_*.ipk; do 
        [ -f "$PKG" ] && echo -e "${CYAN}→ Устанавливаем${NC} $PKG" && opkg install --force-reinstall "$PKG" >/dev/null 2>&1 || { echo -e "\n${RED}✗ Не удалось установить $PKG!${NC}\n"; read -p "Нажмите Enter..." dummy; return; }
    done
    
    echo -e "${CYAN}→ Удаляем временные файлы${NC}"
    cd /
    rm -rf "$WORKDIR" /tmp/*.ipk /tmp/*.zip /tmp/*zapret* 2>/dev/null
    
    if [ -f /etc/init.d/zapret ]; then 
        echo -e "${GREEN}✓ Zapret установлен!${NC}\n"
        [ "$NO_PAUSE" != "1" ] && read -p "Нажмите Enter..." dummy
    else 
        echo -e "\n${RED}✗ Zapret не был установлен!${NC}\n"
        read -p "Нажмите Enter..." dummy
    fi
}

# ==========================================
# СТРАТЕГИЯ: YT/DS+ROCKET LEAGUE
# ==========================================
strategy_ytdsl() { 
    printf '%s\n' "#v6" "#Yv02" "--filter-tcp=443" "--hostlist=/opt/zapret/ipset/zapret-hosts-google.txt" "--dpi-desync=multisplit" "--dpi-desync-split-pos=1,sniext+1" "--dpi-desync-split-seqovl=1"
    printf '%s\n' "--new" "--filter-tcp=443" "--hostlist-exclude=/opt/zapret/ipset/zapret-hosts-user-exclude.txt" "--dpi-desync=hostfakesplit" "--dpi-desync-hostfakesplit-mod=host=max.ru" "--dpi-desync-hostfakesplit-midhost=host-2" "--dpi-desync-split-seqovl=726" "--dpi-desync-fooling=badsum,badseq" "--dpi-desync-badseq-increment=0"
    printf '%s\n' "--new" "--filter-udp=19294-19344,50000-50100" "--filter-l7=discord,stun" "--dpi-desync=fake" "--dpi-desync-repeats=6"
    printf '%s\n' "--new" "--filter-tcp=2053,2083,2087,2096,8443" "--hostlist-domains=discord.media" "--dpi-desync=multisplit" "--dpi-desync-split-seqovl=652" "--dpi-desync-split-pos=2" "--dpi-desync-split-seqovl-pattern=/opt/zapret/files/fake/tls_clienthello_www_google_com.bin"
    printf '%s\n' "--new" "--filter-udp=1024-19293,19345-49999,50101-65535" "--dpi-desync=fake" "--dpi-desync-cutoff=d2" "--dpi-desync-any-protocol=1" "--dpi-desync-fake-unknown-udp=/opt/zapret/files/fake/quic_initial_www_google_com.bin"
}

# ==========================================
# УСТАНОВКА СТРАТЕГИИ
# ==========================================
install_strategy() { 
    local version="$1"
    local NO_PAUSE="${2:-0}"
    local fileGP="/opt/zapret/ipset/zapret-hosts-google.txt"
    
    [ "$NO_PAUSE" != "1" ] && echo
    echo -e "${ORANGE}▶ Устанавливаем стратегию ${BLUE}$version${NC}\n${CYAN}→ Меняем стратегию${NC}"
    
    sed -i "/^[[:space:]]*option NFQWS_OPT '/,\$d" "$CONF"
    { echo "  option NFQWS_OPT '"
      strategy_"$version"
      echo "'"
    } >> "$CONF"
    
    # Add Google domains
    echo "$GOOGLE_DOMAINS" | tr '|' '\n' | grep -Fxv -f "$fileGP" 2>/dev/null >> "$fileGP"
    
    echo -e "${CYAN}→ Редактируем${NC} /etc/hosts${NC}"
    hosts_add
    
    echo -e "${CYAN}→ Добавляем домены в исключения${NC}"
    rm -f "$EXCLUDE_FILE"
    wget -q -U "Mozilla/5.0" -O "$EXCLUDE_FILE" "$EXCLUDE_URL" 2>/dev/null || echo -e "\n${DGRAY}! Не удалось загрузить exclude файл${NC}\n"
    
    echo -e "${CYAN}→ Применяем новую стратегию и настройки${NC}"
    ZAPRET_RESTART
    echo -e "${GREEN}✓ Стратегия${NC} ${BLUE}$version${GREEN} установлена!${NC}"
    [ "$NO_PAUSE" != "1" ] && echo && read -p "Нажмите Enter..." dummy
}

# ==========================================
# DPI CHECKER - РАСШИРЕННАЯ ВЕРСИЯ 2.0
# ==========================================
dpi_check() {
    echo -e "\n${ORANGE}▶ DPI Checker v2.0 - Полная проверка соединения${NC}\n"
    
    # Проверка TCP на портах 16-20
    echo -e "${CYAN}→ TCP ПОРТОВ 16-20:${NC}"
    for port in 16 17 18 19 20; do
        timeout 2 bash -c "echo > /dev/tcp/8.8.8.8/$port" 2>/dev/null && \
            echo -e "${RED}✗ $port: ОТКРЫТ${NC}" || \
            echo -e "${GREEN}✓ $port: Недоступен${NC}"
    done
    
    # ОСНОВНЫЕ СЕРВИСЫ
    echo -e "\n${CYAN}→ ОСНОВНЫЕ СЕРВИСЫ:${NC}"
    curl -s --connect-timeout 4 -m 4 "https://www.youtube.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ YouTube${NC}" || echo -e "${RED}✗ YouTube${NC}"
    curl -s --connect-timeout 4 -m 4 "https://discord.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ Discord${NC}" || echo -e "${RED}✗ Discord${NC}"
    curl -s --connect-timeout 4 -m 4 "https://steampowered.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ Steam${NC}" || echo -e "${RED}✗ Steam${NC}"
    
    # МЕССЕНДЖЕРЫ И ЗВОНКИ
    echo -e "\n${CYAN}→ МЕССЕНДЖЕРЫ И ЗВОНКИ:${NC}"
    curl -s --connect-timeout 4 -m 4 "https://web.whatsapp.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ WhatsApp (звонки/сообщения)${NC}" || echo -e "${RED}✗ WhatsApp${NC}"
    curl -s --connect-timeout 4 -m 4 "https://web.telegram.org" >/dev/null 2>&1 && echo -e "${GREEN}✓ Telegram (сообщения/звонки)${NC}" || echo -e "${RED}✗ Telegram${NC}"
    curl -s --connect-timeout 4 -m 4 "https://www.icloud.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ FaceTime/iCloud${NC}" || echo -e "${RED}✗ FaceTime/iCloud${NC}"
    
    # CLOUDFLARE ЕВРОПА
    echo -e "\n${CYAN}→ CLOUDFLARE (EU):${NC}"
    curl -s --connect-timeout 4 -m 4 "https://1.1.1.1" >/dev/null 2>&1 && echo -e "${GREEN}✓ Cloudflare 1.1.1.1${NC}" || echo -e "${RED}✗ Cloudflare${NC}"
    curl -s --connect-timeout 4 -m 4 "https://cloudflare.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ Cloudflare CDN${NC}" || echo -e "${RED}✗ Cloudflare CDN${NC}"
    
    # AMAZON EU SERVERS
    echo -e "\n${CYAN}→ AMAZON AWS EU:${NC}"
    curl -s --connect-timeout 4 -m 4 "https://eu-west-1.amazonaws.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ AWS EU-W1 (Ireland)${NC}" || echo -e "${RED}✗ AWS EU-W1${NC}"
    curl -s --connect-timeout 4 -m 4 "https://eu-central-1.amazonaws.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ AWS EU-C1 (Frankfurt)${NC}" || echo -e "${RED}✗ AWS EU-C1${NC}"
    curl -s --connect-timeout 4 -m 4 "https://s3.eu-west-1.amazonaws.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ AWS S3 EU-W1${NC}" || echo -e "${RED}✗ AWS S3 EU-W1${NC}"
    
    # ROCKET LEAGUE EU SERVERS
    echo -e "\n${CYAN}→ ROCKET LEAGUE EU:${NC}"
    curl -s --connect-timeout 4 -m 4 "https://ec1-prod.psyonix.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ RL EU1 (Primary)${NC}" || echo -e "${RED}✗ RL EU1${NC}"
    curl -s --connect-timeout 4 -m 4 "https://ec2-prod.psyonix.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ RL EU2 (Secondary)${NC}" || echo -e "${RED}✗ RL EU2${NC}"
    curl -s --connect-timeout 4 -m 4 "https://psyonix.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ Psyonix CDN${NC}" || echo -e "${RED}✗ Psyonix CDN${NC}"
    
    # UDP ПОРТЫ ДЛЯ ИГР
    echo -e "\n${CYAN}→ UDP ПОРТЫ (ИГРЫ):${NC}"
    for port in 7777 7778 27015 27016; do
        timeout 2 bash -c "echo -n | nc -u -w1 8.8.8.8 $port" 2>/dev/null && \
            echo -e "${GREEN}✓ UDP $port: доступен${NC}" || \
            echo -e "${RED}✗ UDP $port: недоступен${NC}"
    done
    
    # ДОПОЛНИТЕЛЬНЫЕ СЕРВИСЫ
    echo -e "\n${CYAN}→ ДОПОЛНИТЕЛЬНЫЕ:${NC}"
    curl -s --connect-timeout 4 -m 4 "https://twitch.tv" >/dev/null 2>&1 && echo -e "${GREEN}✓ Twitch${NC}" || echo -e "${RED}✗ Twitch${NC}"
    curl -s --connect-timeout 4 -m 4 "https://epicgames.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ Epic (Fortnite)${NC}" || echo -e "${RED}✗ Epic${NC}"
    curl -s --connect-timeout 4 -m 4 "https://playstation.com" >/dev/null 2>&1 && echo -e "${GREEN}✓ PSN${NC}" || echo -e "${RED}✗ PSN${NC}"
    
    echo -e "\n${DGRAY}RL EU: ec1/ec2-prod.psyonix.com | AWS EU: eu-west-1/eu-central-1${NC}"
    echo -e "${DGRAY}Docs: https://hyperion-cs.github.io/dpi-checkers/ru/tcp-16-20/${NC}\n"
    read -p "Нажмите Enter..." dummy
}

# ==========================================
# START/STOP ZAPRET
# ==========================================
stop_zapret() { 
    echo -e "\n${ORANGE}▶ Останавливаем Zapret${NC}\n${CYAN}→ Останавливаем${NC} Zapret"
    /etc/init.d/zapret stop >/dev/null 2>&1
    for pid in $(pgrep -f /opt/zapret 2>/dev/null); do kill -9 "$pid" 2>/dev/null; done
    echo -e "${GREEN}✓ Zapret остановлен!${NC}\n"
    read -p "Нажмите Enter..." dummy
}

start_zapret() { 
    if [ -f /etc/init.d/zapret ]; then 
        echo -e "\n${ORANGE}▶ Запускаем Zapret${NC}"
        echo -e "${CYAN}→ Запускаем${NC} Zapret"
        /etc/init.d/zapret start >/dev/null 2>&1
        ZAPRET_RESTART
        echo -e "${GREEN}✓ Zapret запущен!${NC}\n"
    else 
        echo -e "\n${RED}✗ Zapret не установлен!${NC}\n"
    fi
    read -p "Нажмите Enter..." dummy
}

# ==========================================
# ПОЛНОЕ УДАЛЕНИЕ ZAPRET
# ==========================================
uninstall_zapret() { 
    local NO_PAUSE=$1
    [ "$NO_PAUSE" != "1" ] && echo
    echo -e "${ORANGE}▶ Удаляем ZAPRET${NC}\n${CYAN}→ Останавливаем${NC} zapret\n${CYAN}→ Убиваем процессы${NC}"
    /etc/init.d/zapret stop >/dev/null 2>&1
    for pid in $(pgrep -f /opt/zapret 2>/dev/null); do kill -9 "$pid" 2>/dev/null; done
    
    echo -e "${CYAN}→ Удаляем пакеты${NC}"
    opkg --force-removal-of-dependent-packages --autoremove remove zapret luci-app-zapret >/dev/null 2>&1
    
    echo -e "${CYAN}→ Удаляем временные файлы${NC}"
    rm -rf /opt/zapret /etc/config/zapret /etc/firewall.zapret /etc/init.d/zapret /tmp/*zapret* /var/run/*zapret* /tmp/*.ipk /tmp/*.zip 2>/dev/null
    crontab -l 2>/dev/null | grep -v -i "zapret" | crontab - 2>/dev/null
    nft list tables 2>/dev/null | awk '{print $2}' | grep -E '(zapret|ZAPRET)' | while read t; do [ -n "$t" ] && nft delete table "$t" 2>/dev/null; done
    rm -f "$FINAL_STR" "$NEW_STR" "$OLD_STR" "$SAVED_STR" "$TMP_LIST" $HOSTS_USER $BACKUP_FILE
    
    hosts_clear
    echo -e "${GREEN}✓ Zapret полностью удалён!${NC}\n"
    [ "$NO_PAUSE" != "1" ] && read -p "Нажмите Enter..." dummy
}

# ==========================================
# ВЕРНУТЬ НАСТРОЙКИ ПО УМОЛЧАНИЮ
# ==========================================
comeback_def() { 
    if [ -f /opt/zapret/restore-def-cfg.sh ]; then 
        echo -e "\n${ORANGE}▶ Возвращаем настройки по умолчанию${NC}"
        rm -f /opt/zapret/init.d/openwrt/custom.d/50-script.sh
        for i in 1 2 3 4; do rm -f "/opt/zapret/ipset/cust$i.txt"; done
        [ -f /etc/init.d/zapret ] && /etc/init.d/zapret stop >/dev/null 2>&1
        echo -e "${CYAN}→ Возвращаем${NC} настройки${CYAN},${NC} стратегию${CYAN} и${NC} hostlist${CYAN} к значениям по умолчанию${NC}"
        cp -f /opt/zapret/ipset_def/* /opt/zapret/ipset/
        chmod +x /opt/zapret/restore-def-cfg.sh && /opt/zapret/restore-def-cfg.sh
        ZAPRET_RESTART
        hosts_clear
        echo -e "${GREEN}✓ Настройки по умолчанию возвращены!${NC}\n"
    else 
        echo -e "\n${RED}✗ Zapret не установлен!${NC}\n"
    fi
    read -p "Нажмите Enter..." dummy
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
    yv_ver=""
    for i in $(seq -w 1 50); do 
        grep -q "#Yv$i" "$CONF" && { yv_ver="Yv$i"; break; }
    done
}

# ==========================================
# ГЛАВНОЕ МЕНЮ
# ==========================================
show_menu() { 
    get_versions
    show_current_strategy
    clear
    echo -e "╔════════════════════════════════════════╗"
    echo -e "║     ${BLUE}MaxOutDPI v$ZAPRET_MANAGER_VERSION${NC}           ║"
    echo -e "║  ${ORANGE}Advanced Zapret DPI Bypass Tool${NC}     ║"
    echo -e "╚════════════════════════════════════════╝\n"
    
    echo -e "${YELLOW}Установленная версия:${NC}   ${INST_COLOR}$INSTALLED_DISPLAY${NC}"
    [ -n "$ZAPRET_STATUS" ] && echo -e "${YELLOW}Статус Zapret:${NC}          $ZAPRET_STATUS"
    [ -f "$CONF" ] && [ -n "$ver" ] && echo -e "${YELLOW}Текущая стратегия:${NC}      ${BLUE}$ver${NC}"
    [ -n "$yv_ver" ] && echo -e "${YELLOW}YouTube вариант:${NC}        ${BLUE}$yv_ver${NC}"
    
    pgrep -f "/opt/zapret" >/dev/null 2>&1 && str_stp_zpr="⊗ Остановить" || str_stp_zpr="▶ Запустить"
    
    echo -e "\n${CYAN}1) ${GREEN}Установить${NC} Zapret"
    echo -e "${CYAN}2) ${GREEN}Установить стратегию${NC} YT/DS+Rocket League"
    echo -e "${CYAN}3) ${GREEN}Проверить${NC} DPI Bypass (РАСШИРЕННО v2.0)"
    echo -e "${CYAN}4) ${GREEN}Вернуть${NC} настройки по умолчанию"
    echo -e "${CYAN}5) ${GREEN}$str_stp_zpr${NC} Zapret"
    echo -e "${CYAN}6) ${GREEN}Удалить${NC} Zapret"
    echo -e "${CYAN}7) ${GREEN}Полная переустановка и конфигурация${NC}"
    echo -ne "${CYAN}Enter) ${GREEN}Выход${NC}\n\n${YELLOW}Выберите пункт:${NC} "
    read choice
    
    case "$choice" in
        1) install_Zapret ;;
        2) [ -f "$CONF" ] && install_strategy ytdsl || { echo -e "\n${RED}✗ Zapret не установлен!${NC}\n"; read -p "Нажмите Enter..." dummy; } ;;
        3) dpi_check ;;
        4) comeback_def ;;
        5) pgrep -f /opt/zapret >/dev/null 2>&1 && stop_zapret || start_zapret ;;
        6) uninstall_zapret ;;
        7) uninstall_zapret "1"; install_Zapret "1"; [ -f "$CONF" ] && install_strategy ytdsl "1"; echo -e "\n${GREEN}✓ MaxOutDPI полностью настроен!${NC}\n"; read -p "Нажмите Enter..." dummy ;;
        *) echo; exit 0 ;;
    esac
}

# ==========================================
# ГЛАВНЫЙ ЦИКЛ
# ==========================================
while true; do 
    show_menu
done
