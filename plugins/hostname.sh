#!/usr/bin/env bash

# Local tmux2k plugin (not in upstream). Chezmoi stores the source outside TPM's
# clone path and a sync script copies it into ~/.config/tmux/plugins/tmux2k/.
current_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$current_dir/../lib/utils.sh"

hostname_icon=$(get_tmux_option "@tmux2k-hostname-icon" "")
use_short=$(get_tmux_option "@tmux2k-hostname-short" "true")

host_value="$(hostname)"
if [[ "$use_short" == "true" ]]; then
    host_value="${host_value%%.*}"
fi

echo "$hostname_icon $host_value"
