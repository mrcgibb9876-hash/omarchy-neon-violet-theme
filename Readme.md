# Neon Violet

A pitch-black Omarchy theme built around a neon-violet cursed-energy glow, derived
straight from the wallpaper's palette: deep `#0a0a0a` black, a signature electric
violet (`#B24BFF`), soft lilac UI text, hot-magenta highlights, and a warm orange
accent lifted from the collar buttons.

High contrast, low light — designed to sit quietly behind a bright subject and let
window borders, prompts and bars carry the glow.

## Palette

| Role            | Hex       |
|-----------------|-----------|
| Background      | `#0a0a0a` |
| Foreground      | `#D8CBE8` |
| Accent (violet) | `#B24BFF` |
| Light lilac     | `#C77DFF` |
| Cursor          | `#A855F7` |
| Magenta         | `#E23DD0` |
| Orange          | `#FF9D3D` |
| Red / error     | `#E0596F` |
| Muted           | `#4A3A63` |

## Install

```bash
omarchy-theme-install https://github.com/<your-user>/omarchy-neon-violet-theme.git
```

Then pick it from the Omarchy theme menu (`SUPER + CTRL + SHIFT + SPACE`) or via
`omarchy-theme-set neon-violet`.

## What's themed

Hyprland (borders, groups, shadows) · Hyprlock · Waybar · Walker · Mako · SwayOSD ·
btop · cava · Alacritty/foot via `colors.toml` · GTK · Chromium · Steam (adw) ·
Heroic · Neovim (aether) · Discord (system24 + vencord) · VS Code.

## Backgrounds

Five pure-black neon wallpapers ship in `backgrounds/`, all native **3840×2160**
(the Megumi one is 3840×2400). Cycle them with `SUPER + CTRL + SPACE`:

- `neon-megumi.png` — the original cleaned wallpaper (UI removed), upscaled to 4K
- `seoul-skyline-neon.png` — Seoul skyline: N Seoul Tower + Lotte-style spire, Han-River reflection
- `seoul-street-neon.png` — Korean street of hangul blade signs receding to a vanishing point
- `busan-coast-neon.png` — Busan coast: Marine City high-rises + a Gwangan-style suspension bridge over the sea
- `rainy-street-neon.png` — rainy neon alley, cyan-leaning, with rain streaks and a heavier wet-street reflection

Rendered at 1.5× and downsampled for anti-aliased edges. Drop more images into
`backgrounds/` to add them to the rotation.


## Custom Waybar (optional)

The theme's top-level `waybar.css` is the standard Omarchy colour contract
(`@background` + `@foreground`, plus extra palette vars). That alone re-colours
the stock bar.

For the richer bar — floating accent-glow pill, violet active workspaces, muted
inactive ones, hover glows, and coloured battery/network/audio states — use the
files in `waybar/`:

```bash
# back up your current bar first
cp -r ~/.config/waybar ~/.config/waybar.bak
# then drop in the custom style (and optionally the matching layout)
cp waybar/style.css   ~/.config/waybar/style.css
cp waybar/config.jsonc ~/.config/waybar/config.jsonc   # optional
omarchy-restart-waybar   # or: pkill waybar; waybar &
```

`style.css` keeps `@import "../omarchy/current/theme/waybar.css";`, so its base
colours still follow whatever Omarchy theme is active. To revert to the stock
bar: Omarchy menu → Update → Config → Waybar.


---
Built from the Omarchy theme structure; palette and wallpaper are custom.
