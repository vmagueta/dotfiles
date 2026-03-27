# dotfiles

My personal development environment configuration.

## What's included

| Config | Description |
|--------|-------------|
| `zsh/.zshrc` | Zsh shell configuration with autosuggestions, history, and aliases |
| `zsh/.zshenv` | Zsh environment (Cargo/Rust path) |
| `git/.gitconfig` | Git identity and push settings |
| `ghostty/config` | Ghostty terminal — custom theme, keybindings, and UI |
| `alacritty/dank-theme.toml` | Alacritty color scheme |

## Installation

```bash
git clone https://github.com/vmagueta/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

The install script creates symlinks from the repo to the expected config paths. Editing the files in the repo automatically updates the active config.

## Secrets

Environment variables with credentials are stored in `~/.secrets` (not tracked). The `.zshrc` sources it automatically:

```bash
[ -f ~/.secrets ] && source ~/.secrets
```

## Dependencies

- [Zsh](https://www.zsh.org/) + [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [Starship](https://starship.rs/) prompt
- [Ghostty](https://ghostty.org/) terminal
- [Keychain](https://www.funtoo.org/Funtoo:Keychain) for SSH agent management

## Stack

- OS: Fedora Linux
- Shell: Zsh
- Terminal: Ghostty
- Prompt: Starship
