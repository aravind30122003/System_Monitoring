#!/bin/bash
# Author: Aravind
# Project: System Monitoring Script
# Purpose: Monitor CPU, Memory, Disk and send alerts

# Thresholds
CPU_T=80
MEM_T=70
DISK_T=70
EMAIL="aravindmurugesan3012@gmail.com"

# CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')
CPU_INT=${CPU%.*}
# Memory Usage
MEM=$(free | grep "Mem" | awk '{print $3/$2 * 100}')
MEMORY_INT=$(printf "%.0f" $MEM)
# Disk Usage
DISK=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')

# Print results
echo "CPU: $CPU_INT% | Memory: $MEMORY_INT% | Disk: $DISK%"

# Check thresholds
if [ "$CPU_INT" -ge "$CPU_T" ]; then
  echo "ALERT: CPU usage is $CPU_INT%" | mail -s "CPU Alert" $EMAIL
fi

if [ "$MEMORY_INT" -ge "$MEM_T" ]; then
  echo "ALERT: Memory usage is $MEMORY_INT%" | mail -s "Memory Alert" $EMAIL
fi

if [ "$DISK" -ge "$DISK_T" ]; then
  echo "ALERT: Disk usage is $DISK%" | mail -s "Disk Alert" $EMAIL
fi
