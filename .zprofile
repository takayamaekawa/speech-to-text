export BASH_SILENCE_DEPRECATION_WARNING=1

# Load .zshrc if it exists
if [ -f ~/.zshrc ]; then
    source ~/.zshrc
fi

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

export EMSDK_QUIET=1
source "$HOME/git/emsdk/emsdk_env.sh"

# Setting PATH for Python 3.14
# The original version is saved in .zprofile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.14/bin:${PATH}"
export PATH
