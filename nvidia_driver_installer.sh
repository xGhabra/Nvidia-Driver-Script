#This is my script i hope u like it
#For Donation in BTC:3Cokc7Ax3Dtu2J7DEE3bHqa34o7wiVDANz
#Thank you!!!!!!!!!!
#!/bin/bash
# Must run as root!!!
if [[ $EUID -ne 0 ]]; then
   echo "Run as root!"
   exit 1
fi
echo "[+] Updating system..."
apt update && apt -y upgrade

echo "[+] Installing required packages..."
apt -y install linux-headers-$(uname -r) dkms nvidia-driver firmware-misc-nonfree

echo "[+] Disabling Nouveau..."
cat >/etc/modprobe.d/blacklist-nouveau.conf <<EOF
blacklist nouveau
options nouveau modeset=0
EOF

echo "[+] Updating initramfs..."
update-initramfs -u

echo "[+] Ensuring nouveau is really disabled at boot..."
if lsmod | grep -i nouveau >/dev/null; then
    echo "[!] Nouveau is currently loaded. It will be removed after reboot."
fi

echo "[+] All steps complete."
echo "[+] Rebooting in 5 seconds..."
sleep 5
reboot
