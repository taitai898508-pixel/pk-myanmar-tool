#!/bin/bash

# ===== COLORS =====
R='\033[1;31m'
G='\033[1;32m'
Y='\033[1;33m'
B='\033[1;34m'
P='\033[1;35m'
C='\033[1;36m'
W='\033[0m'

UNPAK="/sdcard/termux/unpak"
REPAK="/sdcard/termux/repak"

draw_ui() {
clear

echo -e "${R}██████╗ ${G}██╗  ██╗ ${Y}███╗   ███╗ ${B}██╗   ██╗ ${P}█████╗"
echo -e "${G}██╔══██╗${Y}██║ ██╔╝${B}████╗ ████║${P}╚██╗ ██╔╝${C}██╔══██╗"
echo -e "${Y}██████╔╝${B}█████╔╝ ${P}██╔████╔██║ ${C}╚████╔╝ ${R}███████║"
echo -e "${B}██╔═══╝ ${P}██╔═██╗ ${C}██║╚██╔╝██║  ${R}╚██╔╝  ${G}██╔══██║"
echo -e "${P}██║     ${C}██║  ██╗${R}██║ ╚═╝ ██║   ${G}██║   ${Y}██║  ██║"
echo -e "${C}╚═╝     ${R}╚═╝  ╚═╝${G}╚═╝     ╚═╝   ${Y}╚═╝   ${B}╚═╝  ╚═╝${W}"

echo ""

echo -e "${P}╔══════════════════════════════╗"
echo -e "${C}║   PK MYANMAR TOOL 🇲🇲       ║"
echo -e "${P}╠══════════════════════════════╣"
echo -e "${G}║ [1] ▶ UNPACK ALL FILES      ║"
echo -e "${Y}║ [2] ▶ REPACK FOLDER         ║"
echo -e "${R}║ [0] ▶ EXIT                  ║"
echo -e "${P}╚══════════════════════════════╝${W}"
echo ""
}

unpack_all() {
mkdir -p "$UNPAK/output"

for file in "$UNPAK"/*; do
case "$file" in
*.zip) unzip "$file" -d "$UNPAK/output" ;;
*.rar) 7z x "$file" -o"$UNPAK/output" ;;
*.7z) 7z x "$file" -o"$UNPAK/output" ;;
*.tar) tar -xf "$file" -C "$UNPAK/output" ;;
*) echo -e "${R}Skip: $file${W}" ;;
esac
done

echo -e "${G}[✔ DONE 🔥] Unpacked → $UNPAK/output${W}"
}

repack_all() {
zip -r "$REPAK/new.zip" "$REPAK/output"
echo -e "${G}[✔ DONE 🔥] Repacked → $REPAK/new.zip${W}"
}

while true; do

draw_ui
read -p ">> Select : " opt

case $opt in
1) unpack_all; sleep 2 ;;
2) repack_all; sleep 2 ;;
0) exit ;;
*) echo -e "${R}Invalid${W}"; sleep 1 ;;
esac

done
