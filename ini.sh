#!/bin/sh
# ini.sh - set up the dotfiles on a new machine: fetch pub and pri, stow both into $HOME
set -e

command -v stow >/dev/null || {
  echo "ini.sh: stow is not installed" >&2
  exit 1
}

cd "$(dirname "$0")"

git submodule update --recursive --remote --init

mkdir -p "$HOME/.cache" "$HOME/.local" "$HOME/dox" "$HOME/dwl"

make -C pub install
make -C pri install

# zsh reads ZDOTDIR from the system-wide zshenv, so it has to point at the stowed one
sudo mkdir -p /etc/zsh
sudo ln -sf "$HOME/.config/zsh/.zshenv" /etc/zsh/zshenv
