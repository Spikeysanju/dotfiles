# ASCII BOAT SHELL INTEGRATION START boat
case ":$PATH:" in
  *":/Users/sanju/.ascii/bin:"*) ;;
  *) PATH="/Users/sanju/.ascii/bin:$PATH" ;;
esac
export PATH
# ASCII BOAT SHELL INTEGRATION END boat

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Cleaned and organized .zshrc
# This file sources modular configuration files from the zsh/ directory

# Get the directory where this .zshrc file is located
ZSH_CONFIG_DIR="${${(%):-%x}:A:h}"

# --- PROMPT (must be first for instant prompt)
source "$ZSH_CONFIG_DIR/zsh/prompt.zsh"

# --- EXPORTS (needed early)
source "$ZSH_CONFIG_DIR/zsh/exports.zsh"

# --- SECRETS (API keys and sensitive information)
if [[ -f "$ZSH_CONFIG_DIR/.zsh_secrets" ]]; then
  source "$ZSH_CONFIG_DIR/.zsh_secrets"
fi

# --- PLUGINS (depend on exports)
source "$ZSH_CONFIG_DIR/zsh/plugins.zsh"

# --- ALIASES
source "$ZSH_CONFIG_DIR/zsh/aliases.zsh"

# --- FUNCTIONS
source "$ZSH_CONFIG_DIR/zsh/functions.zsh"

# --- COMPLETIONS
source "$ZSH_CONFIG_DIR/zsh/completions.zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Maestro
export PATH="$PATH:$HOME/.maestro/bin"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"

# grok
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
export PATH="$HOME/.local/bin:$PATH"

# ASCII BOAT SHELL INTEGRATION START boat
boat() {
  current_file=$(mktemp)
  convo_file=$(mktemp)
  old_current_file=${BOAT_CURRENT_ID_FILE-}
  old_convo_file=${BOAT_CURRENT_CONVO_FILE-}
  export BOAT_CURRENT_ID_FILE="$current_file"
  export BOAT_CURRENT_CONVO_FILE="$convo_file"
  command "/Users/sanju/.ascii/bin/boat" "$@"
  boat_status=$?
  if [ "$boat_status" -eq 0 ]; then
    case "${1:-}" in
      new|start|fork)
        if [ -s "$current_file" ]; then
          current_id=$(tr -d '[:space:]' < "$current_file")
          if [ -n "$current_id" ]; then export BOAT_CURRENT_ID="$current_id"; fi
        fi
        ;;
    esac
    case "${1:-}" in
      prompt)
        if [ -s "$convo_file" ]; then
          IFS= read -r current_convo < "$convo_file" || current_convo=""
          if [ -n "$current_convo" ]; then export BOAT_CURRENT_CONVO="$current_convo"; fi
        fi
        ;;
    esac
  fi
  if [ -n "$old_current_file" ]; then export BOAT_CURRENT_ID_FILE="$old_current_file"; else unset BOAT_CURRENT_ID_FILE; fi
  if [ -n "$old_convo_file" ]; then export BOAT_CURRENT_CONVO_FILE="$old_convo_file"; else unset BOAT_CURRENT_CONVO_FILE; fi
  rm -f "$current_file" "$convo_file"
  return "$boat_status"
}
# ASCII BOAT SHELL INTEGRATION END boat

# dukoi
export PATH="$HOME/.dukoi/bin:$PATH"


# Added by Antigravity CLI installer
export PATH="/Users/sanju/.local/bin:$PATH"
