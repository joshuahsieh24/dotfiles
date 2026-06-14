#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Safe to re-run. Backs up any real file it replaces.
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TS="$(date +%Y%m%d-%H%M%S)"

# Files to link, relative to repo root (and to $HOME)
FILES=(
  ".bashrc"
  ".bash_aliases"
  ".tmux.conf"
  ".config/kitty/kitty.conf"
  ".config/starship.toml"
  ".config/sesh/sesh.toml"
)

for f in "${FILES[@]}"; do
  src="$DIR/$f"
  dst="$HOME/$f"
  mkdir -p "$(dirname "$dst")"
  # If a real file (not already our symlink) is in the way, back it up
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    mv "$dst" "$dst.backup-$TS"
    echo "backed up existing $dst -> $dst.backup-$TS"
  fi
  ln -sfn "$src" "$dst"
  echo "linked $dst -> $src"
done
echo "Done. Open a new shell (or 'exec bash') to apply."
