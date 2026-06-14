# dotfiles

Personal config for a Kitty + tmux + Starship setup on Ubuntu/GNOME.
Theme: **Catppuccin Mocha** throughout. Version management via **mise**.

## What's here
| File | Purpose |
|---|---|
| `.bashrc` | shell config + modern-CLI integrations (eza/zoxide/fzf/bat) |
| `.bash_aliases` | personal aliases |
| `.tmux.conf` | tmux: tpm plugins, Catppuccin, vi keys, session persistence |
| `.config/kitty/kitty.conf` | Kitty terminal (font, Catppuccin colors) |
| `.config/starship.toml` | Starship prompt (Catppuccin) |

## Install on a new machine
```bash
git clone <your-repo-url> ~/dotfiles
~/dotfiles/install.sh        # symlinks everything into $HOME (backs up existing files)
```

Then install the tooling:
```bash
sudo apt install -y eza zoxide fastfetch du-dust procs duf gnome-tweaks flatpak tmux
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
# in tmux: prefix + I  to install plugins
```

## Editing
Files in `~` are symlinks back into this repo, so edit them normally and
`git commit` here. `install.sh` is idempotent — safe to re-run anytime.
