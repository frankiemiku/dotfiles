#!/usr/bin/env bash
# Stato di Proton VPN per il modulo della barra (waybar vuole una riga JSON).
# "tooltip" è il riquadro che compare passando il mouse: accetta colori e grassetto (markup Pango).
# Colori del riquadro secondo il tema scelto col comando `tema` (scuro se non c'è ancora una scelta)
if [ "$(cat "${XDG_STATE_HOME:-$HOME/.local/state}/tema" 2>/dev/null)" = chiaro ]; then
  acqua='#0f756e'; rosa='#e12885'
else
  acqua='#7fe3da'; rosa='#ff5fa8'
fi

if ip link show proton0 &>/dev/null; then
  server=$(nmcli -t -f NAME,TYPE con show --active | awk -F: '$2=="wireguard"{print $1; exit}' | sed 's/^ProtonVPN //')
  server=${server//[\"\\<>&]/}   # niente caratteri che romperebbero il JSON o il markup
  printf '{"text":"(•̀ᴗ•́)و VPN","class":"on","tooltip":"<span color=\x27%s\x27><b>♪ protetta (•̀ᴗ•́)و</b></span>\\nserver: %s"}\n' "$acqua" "${server:-?}"
elif nmcli -t -f NAME con show --active | grep -qx pvpn-killswitch; then
  printf '{"text":"(°ロ°) VPN!","class":"blocked","tooltip":"<span color=\x27%s\x27><b>internet bloccato! (°ロ°)</b></span>\\nil kill switch ti protegge: riconnetti ♪"}\n' "$rosa"
else
  printf '{"text":"(・_・) VPN","class":"off","tooltip":"<span color=\x27%s\x27><b>VPN spenta (・_・)</b></span>\\nclic per aprire Proton ♪"}\n' "$rosa"
fi
