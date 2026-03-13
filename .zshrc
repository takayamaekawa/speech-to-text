#
# ~/.zshrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
export PROMPT="$ "

# starship
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

# nvm
export NVM_DIR="$HOME/.nvm"
if [ -d "$NVM_DIR" ] && [ -s "$NVM_DIR/nvm.sh" ]; then
  . "$NVM_DIR/nvm.sh" # This loads nvm
fi
if [ -d "$NVM_DIR" ] && [ -s "$NVM_DIR/zsh_completion" ]; then
  . "$NVM_DIR/zsh_completion" # This loads nvm zsh_completion
fi

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
if [ -d "$PYENV_ROOT/bin" ]; then
  export PATH="$PYENV_ROOT/bin:$PATH"
  if command -v pyenv &>/dev/null; then
    eval "$(pyenv init --path)"
    eval "$(pyenv init -)"
    eval "$(pyenv virtualenv-init -)"
  fi
fi

# rustup
if [ -f "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi

# scala
if [ -d "$HOME/.local/share/coursier/bin" ]; then
  export PATH="$PATH:$HOME/.local/share/coursier/bin"
fi

# go
if command -v go &>/dev/null; then
  GOPATH=$(go env GOPATH)
  if [ -n "$GOPATH" ] && [ -d "$GOPATH/bin" ]; then
    export PATH="$PATH:$GOPATH/bin"
  fi
fi

# global
if [ -d "$HOME/.global/bin" ]; then
  export PATH="$PATH:$HOME/.global/bin"
fi

# php-composer
if [ -d "$HOME/.config/composer/vendor/bin" ]; then
  export PHP_CS_FIXER_IGNORE_ENV=1
  export PATH="$PATH:$HOME/.config/composer/vendor/bin"
fi

# wsl
if [ -n "$WSL_DISTRO_NAME" ]; then
  source $HOME/.win/wsl/.zshrc
else
  # only cli using option for me
  # i use kmscon when i work on CLI environment.
  if [ "$COLORTERM" = "kmscon" ]; then
    uim-fep
  fi
fi

# aliases
if command -v wl-copy &>/dev/null; then
  alias wl="wl-copy"
fi
if command -v nvim &>/dev/null; then
  alias n="nvim ./"
fi
if command -v lazygit &>/dev/null; then
  alias lg="lazygit"
fi
if command -v kitty &>/dev/null; then
  alias icat='kitty +kitten icat'
fi

# read secret .zshrc
if [ -f $HOME/.secret/.zshrc ]; then
  source ~/.secret/.zshrc
fi

export EDITOR=nvim

# if there is a .dynamic_zshrc file, source it
if [ -f "$HOME/.dynamic_zshrc" ]; then
  source "$HOME/.dynamic_zshrc"
fi

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

. "$HOME/.local/bin/env"

# Added by LM Studio CLI (lms)
export PATH="$PATH:$HOME/.lmstudio/bin"
# End of LM Studio CLI section


# Kishax infrastructure make completion
# source $HOME/infrastructure/scripts/make-completion

alias curlc='curl -s -o /dev/null -w "%{http_code}\n"'
eval "$(rbenv init - zsh)"

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terraform terraform

#compdef localstack

_localstack_completion() {
    local -a completions
    local -a completions_with_descriptions
    local -a response
    (( ! $+commands[localstack] )) && return 1

    response=("${(@f)$(env COMP_WORDS="${words[*]}" COMP_CWORD=$((CURRENT-1)) _LOCALSTACK_COMPLETE=zsh_complete localstack)}")

    for type key descr in ${response}; do
        if [[ "$type" == "plain" ]]; then
            if [[ "$descr" == "_" ]]; then
                completions+=("$key")
            else
                completions_with_descriptions+=("$key":"$descr")
            fi
        elif [[ "$type" == "dir" ]]; then
            _path_files -/
        elif [[ "$type" == "file" ]]; then
            _path_files -f
        fi
    done

    if [ -n "$completions_with_descriptions" ]; then
        _describe -V unsorted completions_with_descriptions -U
    fi

    if [ -n "$completions" ]; then
        compadd -U -V unsorted -a completions
    fi
}

if [[ $zsh_eval_context[-1] == loadautofunc ]]; then
    # autoload from fpath, call function directly
    _localstack_completion "$@"
else
    # eval/source/. command, register function for later
    compdef _localstack_completion localstack
fi

# test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('$HOME/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "$HOME/anaconda3/etc/profile.d/conda.sh" ]; then
        . "$HOME/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="$HOME/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# The next line updates PATH for the Google Cloud SDK.
if [ -f '$HOME/google-cloud/google-cloud-sdk/path.zsh.inc' ]; then . '$HOME/google-cloud/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '$HOME/google-cloud/google-cloud-sdk/completion.zsh.inc' ]; then . '$HOME/google-cloud/google-cloud-sdk/completion.zsh.inc'; fi

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
export PATH="/opt/homebrew/opt//postgresql@16/bin:$PATH"
