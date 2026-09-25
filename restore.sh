#!/usr/bin/env bash
#
# restore.sh — copy WvB Omarchy Themes into ~/.config/omarchy/themes/
#
# Run from inside this repo (or anywhere, with the repo path adjusted).
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.config/omarchy/themes"
BACKUP_SUFFIX="$(date +%Y%m%dT%H%M%S)"

# --- safety ---
if [ ! -d "$REPO_ROOT/themes" ]; then
  echo "ERROR: themes/ not found in $REPO_ROOT" >&2
  exit 1
fi

mkdir -p "$TARGET"

# --- back up existing themes if there are any ---
EXISTING_COUNT=$(find "$TARGET" -maxdepth 1 -mindepth 1 -type d | wc -l)
if [ "$EXISTING_COUNT" -gt 0 ]; then
  BACKUP_DIR="$TARGET.backup.$BACKUP_SUFFIX"
  echo "Backing up existing themes -> $BACKUP_DIR"
  mkdir -p "$BACKUP_DIR"
  cp -a "$TARGET"/* "$BACKUP_DIR"/
  echo "  ($EXISTING_COUNT theme(s) backed up)"
fi

# --- copy themes from this repo ---
THEME_COUNT=0
for theme_dir in "$REPO_ROOT"/themes/*/; do
  slug="$(basename "$theme_dir")"

  # skip empty theme dirs (like aether with nothing in them)
  has_content=false
  for f in "$theme_dir"/*; do
    if [ -e "$f" ]; then
      has_content=true
      break
    fi
  done
  if [ "$has_content" = false ]; then
    echo "Skipping empty theme: $slug"
    continue
  fi

  dest="$TARGET/$slug"
  echo "Installing theme: $slug"
  rm -rf "$dest"
  cp -a "$theme_dir" "$dest"
  THEME_COUNT=$((THEME_COUNT + 1))
done

echo "---"
echo "Done. $THEME_COUNT theme(s) installed into $TARGET"

# --- restore shell is usually enough; restart if user wants ---
echo ""
echo "Optional: reload the shell to pick up new previews / icons"
echo "  omarchy restart shell"
echo "  omarchy theme set <name>"
