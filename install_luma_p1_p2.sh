#!/bin/bash

# Exit on errors, print commands, ignore unset variables
set -ex +u

# Run the pi install script
chmod +x ./install_pi.sh
./install_pi.sh "$1" "luma_p1_p2/config.txt"

# mount partition 1 as /boot/firmware
mkdir --parent /boot/firmware
mount "${loopdev}p1" /boot/firmware
ls -la /boot/firmware

# Add the database file for the p1/p2 hardware config and default pipeline
mkdir -p /opt/photonvision/photonvision_config
install -v -m 644 luma_p1_p2/photon.sqlite /opt/photonvision/photonvision_config/photon.sqlite

umount /boot/firmware
