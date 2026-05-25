#!/usr/bin/env bash

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8000/ 2>/dev/null)

if [ "$HTTP_STATUS" = "200" ]; then
    echo "OK: Service is healthy (HTTP $HTTP_STATUS)"
    exit 0
else
    echo "FAIL: Service is unhealthy (HTTP $HTTP_STATUS)"
    exit 1
fi
