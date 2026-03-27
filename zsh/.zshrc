# Completion
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
setopt AUTO_MENU

# Autosuggestions
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# SSH Agent
eval $(keychain --eval --quiet id_ed25519)

# Cursor
export XCURSOR_SIZE=24
export XCURSOR_THEME=Adwaita

# NVM
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Secrets (not tracked by dotfiles)
[ -f ~/.secrets ] && source ~/.secrets

# Alias
alias runvpn='sudo bash -c "OPENSSL_CONF=/dev/null nohup openvpn --config ~/Downloads/client.ovpn --tls-cipher \"DEFAULT:@SECLEVEL=0\" --auth-user-pass /etc/openvpn/auth.txt > /dev/null 2>&1 &" && sleep 5 && gio mount smb://Ripe@10.0.0.11/ripe 2>/dev/null && nautilus smb://Ripe@10.0.0.11/ripe &'
alias opennas='gio mount smb://Ripe@10.0.0.11/ripe 2>/dev/null; nautilus smb://Ripe@10.0.0.11/ripe &'
alias stopvpn='sudo killall openvpn'

# Starship (keep last)
eval "$(starship init zsh)"

. "$HOME/.local/bin/env"
