#!/bin/zsh
set -e
set -o pipefail

DOTFILES="$HOME/dotfiles"

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"

ICLOUD="$HOME/Library/Mobile Documents/com~apple~CloudDocs"
ln -sf "$ICLOUD/secrets/.secrets" "$HOME/.secrets"

brew install stow
cd "$DOTFILES" && stow brew ghostty git zed zsh
source "$HOME/.zshenv"

brew bundle --global

eval "$(fnm env)"
fnm install --lts
curl -fsSL https://get.pnpm.io/install.sh | PNPM_NO_MODIFY_PATH=1 sh -

gh auth status &>/dev/null || gh auth login

zsh "$DOTFILES/macos/defaults.sh"
