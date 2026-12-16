#!/bin/bash

THRESHOLD=80
USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ВНИМАНИЕ! Диск заполнен на $USAGE%. Порог: $THRESHOLD%." | tee -a disk_alert.log
else
    echo "Диск в норме. Использовано $USAGE%."
fi
