#!/bin/bash

date

echo "uptime:"

uptime
echo "Currently connected:"
w
echo "--------"
echo "Last login:"

last -a | head -3
echo "---------------------------------------------"
echo "---------------------------------------------"
echo "disl and memory usage:"
df -h | xargs |awk '{print "Free/tolal disk: " $11 " / " $9}'

free -m | xargs | awk '{print "Free/total memory" $17 " / " $8 " MB"}'
echo "-----------------------------------------"
echo "---------------------------------------------"
echo "Utilization and most expensive processes:"

top -b | head -3
echo "---------------------------------------------"
echo 
top -b | head -10 | tail -4

echo "---------------------------------------------"
echo "---------------------------------------------"
echo "open tcp ports:"
nmap -p -T4 192.168.100.34 T:3000-4000
ip addr show
echo "---------------------------------------------"
echo "---------------------------------------------"
echo "Current connections:"
ss -s

echo "---------------------------------------------"
echo "---------------------------------------------"
nmap -sn 192.168.100.0/24

