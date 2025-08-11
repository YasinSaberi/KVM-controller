#!/bin/bash

echo "=== KVM Toggle Script ==="
echo "Usage: $0 on|off"

if [ "$1" == "off" ]; then
    echo "[INFO] Turning KVM OFF (for VirtualBox)..."
    # Stop Docker Desktop processes
    pkill -f docker-desktop
    pkill -f vpnkit
    pkill -f qemu-system
    # Unload KVM module
    if lsmod | grep -q kvm_intel; then
        sudo modprobe -r kvm_intel
    elif lsmod | grep -q kvm_amd; then
        sudo modprobe -r kvm_amd
    fi
    echo "[OK] KVM is now OFF."

elif [ "$1" == "on" ]; then
    echo "[INFO] Turning KVM ON (for Docker Desktop)..."
    # Load KVM module
    if grep -q Intel /proc/cpuinfo; then
        sudo modprobe kvm_intel
    elif grep -q AMD /proc/cpuinfo; then
        sudo modprobe kvm_amd
    fi
    # Start Docker Desktop
    nohup docker-desktop >/dev/null 2>&1 &
    echo "[OK] KVM is now ON."

else
    echo "[ERROR] You must specify 'on' or 'off'."
    exit 1
fi

