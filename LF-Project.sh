#!/bin/bash

while getopts "h" flag; do
    case $flag in
    h)
            printf "Linux Fundamental Scan!\n"
            printf -- "---------------------------------\n"
            printf "This tool gathers and displays basic information about your system: \n"
            printf "[*]The System's Public IP.\n"
            printf "[*]The NICs private IP.\n"
            printf "[*]The systems MAC address.\n"
            printf "[*]CPU usage of top 5 processes.\n"
            printf "[*]Total and Available memory.\n"
            printf "[*]Active services with their status.\n"
            printf "[*]Top 10 largest files in /home.\n"
            exit 0
            ;;
    esac
done        

#System Diagnostics
#1. Identify the system's public IP.
printf -- "Public IP\n"
printf -- "---------------------------\n"

curl -4 icanhazip.com
echo
#2. Identify the private IP address assigned to the system's network interface.
printf -- "Private IP\n"
printf -- "---------------------------\n"
hostname -i # could also be: ip addr show | grep -A 1 eth0 | grep inet | awk '{printf $2}'
echo
#3. Display the MAC address (masking sensitive portions for security).
printf -- "MAC address & vendor\n"
printf -- "---------------------------\n"
MAC=$(ifconfig -a | grep ether | awk '{printf $2}')
echo $MAC
curl -s "https://api.macvendors.com/$MAC"
echo
echo
#4. Display the percentage of CPU usage for the top 5 processes.
printf -- "CPU Usage of top 5 Processes\n"
printf -- "---------------------------\n"
ps -eo pid,%cpu,command --sort=%cpu | tail -n 5 | grep -v 'ps -eo pid'
echo
#5. Display memory usage statistics: total and available memory.
printf -- "total & available memory\n"
printf -- "---------------------------\n"
free -gh | grep -v Swap | awk '/Mem:/ {printf "Total: %s\nUsed: %s\nFree: %s\n", $2, $3, $4}'
echo
#6. List active system services with their status.
printf -- "Active services with status\n"
printf -- "---------------------------\n"
service  --status-all | grep -F '[ + ]'
echo
#7. Locate the Top 10 Largest Files in /home.
printf -- "Top 10 Largest Filed in /home\n"
printf -- "---------------------------\n"
find /home/ -type f -exec du -h {} + 2>/dev/null | sort -rh | head -n 10


