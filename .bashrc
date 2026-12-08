# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# Load modular Bash configuration
for priority in {00..99}; do
    while IFS= read -r -d '' file; do
        source "$file"
    done < <(find "$HOME/.bashrc.d/modules" -type f -name ".$priority-bashrc_*" -print0)
done

_refresh
