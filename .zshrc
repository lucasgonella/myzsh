# =========================
# OH MY ZSH
# =========================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="bira"

plugins=(
  git
  sudo
  kubectl
  terraform
  web-search
  colored-man-pages
  history
)

# =========================
# HISTÓRICO
# =========================
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY

# =========================
# NAVEGAÇÃO / UX
# =========================
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt INTERACTIVE_COMMENTS

autoload -Uz compinit
compinit

# autocomplete menu
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# =========================
# EDITOR
# =========================
export EDITOR=nano
export VISUAL=nano

# =========================
# NVM / NODE
# =========================
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# =========================
# CARREGA OH MY ZSH
# =========================
source $ZSH/oh-my-zsh.sh

# =========================
# ALIASES BÁSICOS
# =========================
alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'
alias cls='clear'
alias reload='source ~/.zshrc'
alias zshconfig='nano ~/.zshrc'
alias ohmyzsh='nano ~/.oh-my-zsh'
alias python='python3'
# =========================
# SYSADMIN / REDE
# =========================
alias ports='ss -tulpen'
alias listen='ss -tulpen'
alias pingg='ping google.com'
alias myip='curl -4 ifconfig.me'
alias dns='resolvectl status'
alias flushdns='sudo resolvectl flush-caches'
alias psg='ps aux | grep -i'

# =========================
# KUBECTL
# =========================
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kgd='kubectl get deploy'
alias kgn='kubectl get nodes'
alias kaf='kubectl apply -f'
alias kdel='kubectl delete -f'

# =========================
# TERRAFORM
# =========================
alias tf='terraform'
alias tfi='terraform init'
alias tfp='terraform plan'
alias tfa='terraform apply'
alias tfd='terraform destroy'
alias tfv='terraform validate'

# =========================
# GIT
# =========================
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gco='git checkout'
alias gb='git branch'

# =========================
# FUNÇÕES ÚTEIS
# =========================
mkcd() {
  mkdir -p "$1" && cd "$1"
}

extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2) tar xjf "$1" ;;
      *.tar.gz)  tar xzf "$1" ;;
      *.bz2)     bunzip2 "$1" ;;
      *.rar)     unrar x "$1" ;;
      *.gz)      gunzip "$1" ;;
      *.tar)     tar xf "$1" ;;
      *.tbz2)    tar xjf "$1" ;;
      *.tgz)     tar xzf "$1" ;;
      *.zip)     unzip "$1" ;;
      *.7z)      7z x "$1" ;;
      *) echo "Formato não suportado: $1" ;;
    esac
  else
    echo "Arquivo não encontrado: $1"
  fi
}
