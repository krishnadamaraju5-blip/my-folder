
# # Declare the variables
# 1. Fist put the command to check disk usage and cut hte first coloumn
# 2. Declare disk usage threshold
# 3. Declare the server ip 
# 4. Now in  while loop in that loop 
# 5. first declare usage variable should get the only number of disk usage
# 5. Now second declare patition variable should only get the name of the boot


#!/bin/bash

disk_usage=$(df -hT | grep -v Filesystem)
usage_threshold=20
server_ip="$(curl http://169.254.169.254/latest/meta-data/local-ipv4)"

while IFS= read -r line
do
usage="$(echo $line | awk '{print $6}' | cut -d "%" -f1)"
partition="$(echo $line | awk '{print $7}')"
if [ "$usage" -gt "$usage_threshold" ]; then
    message+="High Disk usage on $partition: $usage \n"
fi
done <<< "$disk_usage"

echo -e "$message"
