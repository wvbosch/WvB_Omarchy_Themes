# WvB Omarchy Themes

Personal Omarchy theme collection — backup for reinstall / new-machine restore.

## What's inside

Each subdirectory is a full Omarchy theme (colors, icons, keyboard RGB, lock-screen config, previews, and background wallpapers).

| Theme | Mode | Notes |
|---|---|---|
| airwolf | dark | matrix-green cyberpunk |
| knight-rider | dark | red scanner sweep |
| matrix | dark | green digital rain |
| moving-tactics | dark | green tactical HUD |
| sensmi | dark | cyan accent, minimal |
| windows-11 | dark | soft blue, 10 scenic Win11-style backgrounds |
| windows-11-dark | dark | darker variant of the above |

(The `aether` theme is empty on this machine and was skipped.)

## Restore on a fresh install

```bash
# 1. Clone this repo somewhere
git clone https://github.com/wvbosch/WvB_Omarchy_Themes.git ~/WvB_Omarchy_Themes

# 2. Run the restore script
cd ~/WvB_Omarchy_Themes
chmod +x restore.sh
./restore.sh
```

That copies every theme into `~/.config/omarchy/themes/` (backing up anything already there) and prints what it did.

## Manual restore

```bash
cp -r ~/WvB_Omarchy_Themes/themes/* ~/.config/omarchy/themes/
omarchy theme set <name>
```

## Apply a theme

```bash
omarchy theme set airwolf
omarchy theme bg next      # cycle wallpapers within the current theme
```

## Animated wallpaper (all themes)

Every theme includes the seamless 1080p30 **Airwolf Desert Intercept** animated wallpaper as its first background (`00-airwolf-intercept`):

- Still / picker thumbnail / lock-screen & battery fallback: `backgrounds/00-airwolf-intercept.jpg`
- Seamless looping video (played automatically by Omarchy OWE when plugged in with animations enabled): `backgrounds/loops/00-airwolf-intercept.mp4`

To pull and apply on your Omarchy machine:

```bash
cd ~/WvB_Omarchy_Themes
git pull
./restore.sh
omarchy theme set airwolf   # or any of your 7 themes
```

To force the loop video directly (e.g. on battery):

```bash
omarchy theme bg set ~/.config/omarchy/themes/airwolf/backgrounds/loops/00-airwolf-intercept.mp4
```

## Adding a new theme later

Drop a new folder into `themes/<slug>/` with at least `colors.toml` and (optionally) a `backgrounds/` directory, commit, and push. The restore script picks up anything under `themes/`.
