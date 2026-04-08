#!/usr/bin/env bash

current_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$current_dir/../lib/utils.sh"

# Same separators as the window list
l_sep="$(get_tmux_option "@tmux2k-window-list-left-sep" $'\ue0b6')"
r_sep="$(get_tmux_option "@tmux2k-window-list-right-sep" $'\ue0b4')"

# Colors tied to theme — match active/inactive window pill colors
block_bg="$(get_tmux_option "@tmux2k-black" 'terminal')"
active_bg="$(get_tmux_option "@tmux2k-blue" '#8aadf4')"
inactive_bg="$(get_tmux_option "@tmux2k-gray" 'colour8')"
inactive_fg="#ffffff"

current_session="$(tmux display-message -p '#S' 2>/dev/null || true)"

main() {
    local session_names session_name output=""

    session_names="$(tmux list-sessions -F '#{session_name}' 2>/dev/null || true)"
    if [ -z "$session_names" ]; then
        exit 0
    fi

    local first=1
    while IFS= read -r session_name; do
        [ -z "$session_name" ] && continue
        [ "$first" -eq 0 ] && output="${output}#[bg=${block_bg}] "
        first=0
        if [ "$session_name" = "$current_session" ]; then
            output="${output}#[fg=${active_bg},bg=${block_bg}]${l_sep}#[bg=${active_bg},fg=${block_bg},bold] ${session_name} #[fg=${active_bg},bg=${block_bg}]${r_sep}"
        else
            output="${output}#[fg=${inactive_bg},bg=${block_bg}]${l_sep}#[bg=${inactive_bg},fg=${inactive_fg}] ${session_name} #[fg=${inactive_bg},bg=${block_bg}]${r_sep}"
        fi
    done <<EOF
$session_names
EOF

    echo "$output"
}

main
