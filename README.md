# dotfiles ♪ (＾▽＾)/

Dotfiles da weeb per Arch Linux con Hyprland: kaomoji ovunque perché mi piacciono uwu, spazi di lavoro numerati in giapponese e un desktop rosa e verde acqua.

## Tema chiaro ☀

![Desktop chiaro: barra argento con gli spazi di lavoro in giapponese, terminale chiaro semitrasparente con fastfetch, Miku disegnata a puntini e il prompt starship](screenshot/chiaro-1-desktop.webp)

| Menu delle app e notifica | Centro notifiche | Schermata di blocco |
|---|---|---|
| ![Menu delle app chiaro con righe diagonali verde acqua e Wireshark scelto in rosa, e una notifica in alto a destra](screenshot/chiaro-2-menu.webp) | ![Centro notifiche argento con titolo 通知 e due notifiche](screenshot/chiaro-3-notifiche.webp) | ![Schermata di blocco con ora, data in italiano, avatar e campo password chiaro](screenshot/chiaro-4-blocco.webp) |

## Tema scuro ☾

![Desktop scuro: barra notte semitrasparente con riga sfumata dal verde acqua al rosa, terminale scuro con fastfetch e il prompt starship](screenshot/scuro-1-desktop.webp)

| Menu delle app e notifica | Centro notifiche | Schermata di blocco |
|---|---|---|
| ![Menu delle app scuro con Wireshark scelto in rosa e una notifica scura](screenshot/scuro-2-menu.webp) | ![Centro notifiche scuro con titolo 通知 e due notifiche](screenshot/scuro-3-notifiche.webp) | ![Schermata di blocco con campo password scuro](screenshot/scuro-4-blocco.webp) |

Si passa da un tema all'altro con il comando `tema` (vedi sotto).


## Cosa c'è

- `hyprland`: Hyprland (`hyprland.lua`) e hypridle, con bordi verde acqua e rosa
- `hyprlock`: schermata di blocco
- `waybar`: barra in alto in stile "finestra anni 2000", con un indicatore per la VPN
- `kitty`: terminale, con un tema scuro (`SugoiDark.conf`) e uno chiaro (`SugoiLight.conf`) nella stessa palette
- `bin`: il comando `tema`, che passa tutto il desktop dal tema scuro al chiaro e viceversa (`tema`, `tema chiaro`, `tema scuro`, `tema stato`), il comando `foto` per gli screenshot (Ctrl+Shift+S: finestra; anche `foto area` e `foto schermo`), il comando `vpn-toggle` che mostra e nasconde Proton VPN (Super+N o clic sul modulo VPN), e il comando `saluto`, che lancia fastfetch con il logo a sinistra, sopra o senza logo a seconda di quanto è grande la finestra
- `wofi`: menu delle applicazioni
- `starship`: prompt della shell
- `fastfetch`: info di sistema con una faccina per ogni riga
- `kde`: schemi di colori `SugoiLight` e `SugoiDark` per le app KDE come Dolphin (si sceglie dal menu Impostazioni → Schema di colori della finestra)
- `vscode`: temi `SugoiLight` e `SugoiDark` per VS Code
- `gtk`: Adwaita chiaro o scuro con accenti verde acqua e rosa, per le app GTK3 e GTK4, più un tema scuro kawaii per la finestra di Proton VPN

## Come si installa

Le cartelle si collegano alla home con [GNU Stow](https://www.gnu.org/software/stow/):

```sh
git clone https://github.com/frankiemiku/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow hyprland hyprlock waybar kitty wofi starship gtk fastfetch kde swaync vscode bin
tema scuro
```

### Tema chiaro e scuro

Ogni programma ha due file di colori, uno `-chiaro` e uno `-scuro`: barra (`colori-*.css` e `colori-*.jsonc`), menu delle app (`colori-*`, un colore per riga), notifiche, app GTK3 e GTK4, schermata di blocco, terminale e schema KDE (`SugoiLight` e `SugoiDark`).
Il comando `tema` collega quello giusto col nome che il programma legge (per esempio `colori.css`), cambia la preferenza di sistema (che seguono anche i siti web) e fa rileggere i colori ai programmi aperti. Per questo, dopo `stow`, va lanciato una volta.

Per il prompt serve anche una riga in `~/.bashrc`, prima di `eval "$(starship init bash)"`:

```sh
export STARSHIP_CONFIG="$HOME/.config/starship-attivo.toml"
```

`tema` collega `starship-attivo.toml` a `starship.toml` (tavolozza `SugoiDark`) oppure a una copia che usa `SugoiLight`.

I temi di VS Code si trovano anche sul [Marketplace](https://marketplace.visualstudio.com/items?itemName=frankiemiku.sugoi-theme), come Sugoi Theme.

VS Code cambia tema da solo insieme al sistema, con queste righe nelle impostazioni (`settings.json`):

```json
"window.autoDetectColorScheme": true,
"workbench.preferredDarkColorTheme": "SugoiDark",
"workbench.preferredLightColorTheme": "SugoiLight"
```

Righe sulla barra in alto e sulla tab attiva, ombre dure e scrollbar arrotondata un tema non le può fare: le aggiunge `vscode-barra`, e l'hook di pacman le rimette dopo ogni aggiornamento di VS Code:

```sh
sudo install -Dm755 vscode-barra/vscode-barra /usr/local/bin/vscode-barra
sudo install -Dm644 vscode-barra/vscode-barra.hook /etc/pacman.d/hooks/vscode-barra.hook
sudo vscode-barra
```

Serve il font `CaskaydiaCove Nerd Font` per le icone e `Noto Sans CJK JP` per le scritte in giapponese.

Il disegno a puntini di fastfetch e il cursore non sono inclusi.

Kitty legge anche un file `~/.config/kitty/local.conf`, se esiste, per le impostazioni che valgono solo su un PC.

## Ringraziamenti

- La schermata di blocco parte dal tema [Catppuccin per hyprlock](https://github.com/catppuccin/hyprlock), con licenza MIT (vedi `LICENSE-catppuccin`).
- Sfondo degli screenshot: [wallhaven.cc/w/4xe52l](https://wallhaven.cc/w/4xe52l) (l'artista non è indicato). Non è incluso nel repo.
- I primi dotfiles erano ispirati a quelli di [typecraft](https://github.com/typecraft-dev/dotfiles).
