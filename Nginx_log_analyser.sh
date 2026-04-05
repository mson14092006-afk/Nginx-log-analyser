#!/bin/bash
echo "Nginx log analyser"
log=$1
top_ip_add=$(awk '{print $1}' $log | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}')
echo "Top 5 IP addresses with most requents: "
echo "$top_ip_add"
top_requested_path=$(awk '{print $7}' $log | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}')
echo "Top 5 most requested paths: "
echo "$top_requested_path"
top_response_status=$(awk '$9 ~ /^[0-9]+$/ {print $9}' $log | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}')
echo "Top 5 response status codes: "
echo "$top_response_status"
top_user_agent=$(awk '{print $12}' $log | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}')
echo "Top 5 user agents: "
echo "$top_user_agent"
