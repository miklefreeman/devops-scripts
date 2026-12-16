#!/bin/bash
SITE="https://ya.ru"
LOG_FILE="site_check.log"
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$SITE")
if [ "$HTTP_CODE" -eq 200 ] || [ "$HTTP_CODE" -eq 302 ]; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') Сайт $SITE доступен (код $HTTP_CODE)" | tee -a "$LOG_FILE"
else
    echo "$(date '+%Y-%m-%d %H:%M:%S') ВНИМАНИЕ! Сайт $SITE недоступен (код $HTTP_CODE)" | tee -a "$LOG_FILE"
fi
