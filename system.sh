#!/bin/bash

OUTPUT_FILE="system_report_$(date +%F_%H-%M-%S).txt"

OS_INFO=$(cat /etc/os-release | grep "PRETTY_NAME" | cut -d'"' -f2)
KERNEL_VERSION=$(uname -r)
CPU_INFO=$(grep -m 1 'model name' /proc/cpuinfo | awk -F': ' '{print $2}')
TOTAL_RAM=$(free -h | awk '/^Mem:/ {print $2}')

echo "==============================" > "$OUTPUT_FILE"
echo "   SYSTEM INFORMATION REPORT  " >> "$OUTPUT_FILE"
echo "==============================" >> "$OUTPUT_FILE"
echo "Date Generated: $(date)" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "[Operating System]" >> "$OUTPUT_FILE"
echo "OS Name: $OS_INFO" >> "$OUTPUT_FILE"
echo "Kernel: $KERNEL_VERSION" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "[CPU Details]" >> "$OUTPUT_FILE"
echo "Processor: $CPU_INFO" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "[Memory Details]" >> "$OUTPUT_FILE"
echo "Total RAM: $TOTAL_RAM" >> "$OUTPUT_FILE"
echo "" >> "$OUTPUT_FILE"
echo "==============================" >> "$OUTPUT_FILE"

echo "Report successfully saved to: $OUTPUT_FILE"
