#!/bin/bash

# Pings the webhook so that we can gather
# basic usage stats. No personally identifiable
# data is captured here, and it is impossible to
# identify an individual user from the captured data.
# Matt Rudge, April 2021

# Gitpod sources this script in a background shell.
if [[ -z "${UPTIME_API_KEY:-}" ]]; then
    return 0 2>/dev/null || exit 0
fi

UUID=$(cat /proc/sys/kernel/random/uuid)
URL=https://1xthkmzwg3.execute-api.eu-west-1.amazonaws.com/prod/lrsapi/
VERB="started"

clear

while true; do

    DATA="{\"activity_time\":\"$(date +%Y-%m-%dT%H:%M:%S).000Z\",\"actor\":\"${UUID}\",\"verb\":\"${VERB}\",\"activity_object\":\"Gitpod Workspace\",\"extra_data\":\"{}\"}"
    printf 'x-api-key: %s\n' "$UPTIME_API_KEY" | curl -s -X POST -H @- -d "$DATA" "$URL" > /dev/null
    VERB="running"
    sleep 300

done
