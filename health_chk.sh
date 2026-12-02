


#!/bin/bash

echo "===== IBS Application Health Check ====="

echo "Date and Time:"
date

echo "Server Name:"
hostname

echo "Server Uptime and Load Average:"
uptime

echo "CPU Utilization:"
top -bn1 | head -5

echo "Memory Utilization:"
free -m

echo "Disk Utilization:"
df -h

echo "Tomcat Process Status:"
ps -ef | grep '[t]omcat'

echo "Apache Process Status:"
ps -ef | grep '[h]ttpd'

echo "Application HTTP Status:"
curl -s -o /dev/null -w "%{http_code}\n" http://localhost:8080/

echo "===== Health Check Completed ====="
