#!/bin/bash

set -e

# ===== CONFIGURABLE VARIABLES =====
HWMON_PATH="/sys/devices/platform/asus-nb-wmi/hwmon/hwmon*/"
PWM1="pwm1_enable"
PWM2="pwm2_enable"
ON_VALUE=0
OFF_VALUE=2
# ==================================

usage() {
    echo "Usage: $0 {on|off}" >&2
    exit 1
}

[[ $# -eq 1 ]] || usage

case "$1" in
    on)  value=$ON_VALUE ;;
    off) value=$OFF_VALUE ;;
    *)   usage ;;
esac

dirs=( $HWMON_PATH )
if [[ ${#dirs[@]} -eq 0 ]]; then
    echo "Error: No hwmon directory found at $HWMON_PATH" >&2
    exit 1
fi
dir="${dirs[0]}"

echo "$value" > "${dir}${PWM1}" 2>/dev/null || echo "Warning: Failed to write to ${PWM1}"
echo "$value" > "${dir}${PWM2}" 2>/dev/null || echo "Warning: Failed to write to ${PWM2}"

echo "Fan status:"
for f in "$dir"pwm*_enable; do
    [[ -f $f ]] && echo "  $(basename $f) = $(cat $f)"
done
