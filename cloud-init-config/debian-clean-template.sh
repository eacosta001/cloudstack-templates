#!/bin/bash

truncate -s 0 /etc/machine-id /var/lib/dbus/machine-id
rm -f /etc/udev/rules.d/70*
rm -f /var/lib/dhcp/dhclient.*
rm -f /etc/ssh/*key*
find /var/log -type f -exec rm '{}' \;
rm -f /root/.bash_history
rm -f /home/debian/.bash_history
echo "localhost" > /etc/hostname
passwd --lock root
history -c
history -w
unset HISTFILE
rm debian-clean-template.sh
