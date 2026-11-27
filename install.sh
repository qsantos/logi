#!/bin/sh
# Build logi, install it to ~/.local/bin, and bind the host switch to Super+K
set -eu
cd "$(dirname "$0")"

cargo build --release
install -Dm755 target/release/logi ~/.local/bin/logi

# No argument on purpose: each host reads which input is live and moves everything to the other one,
# so the very same binding does the opposite thing on the other machine
bind() {
    xfconf-query -c xfce4-keyboard-shortcuts -p "$1" -n -t string -s "$2" 2>/dev/null ||
        xfconf-query -c xfce4-keyboard-shortcuts -p "$1" -s "$2"
    printf '%s -> %s\n' "$1" "$2"
}

bind '/commands/custom/<Super>k' "$HOME/.local/bin/logi switch"
# Host 3 has no share of the monitor, so send it the devices and leave the screen where it is
bind '/commands/custom/<Super><Shift>k' "$HOME/.local/bin/logi 3"
