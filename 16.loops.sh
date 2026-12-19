#!/bin/bash

user_id=$(id -u)
logs_folder="/var/logs/shell-scripting"
logs_file="${logs_folder}/${0}.log"
START_TIME=$(date +"%F %T")
END_TIME=$(date +"%F %T")
TOTAL_TIME=$END_TIME-$START_TIME

if [ $user_id -ne 0 ]; then
    echo "Please run the script with sudo access"
    exit 1
fi   

mkdir -p $logs_folder

echo " Script started execution at: $START_TIME"

validate(){
    if [ $1 -ne 0 ]; then
    echo "${2}.....FAILED" | tee -a $l
    else
    echo "${2}....,SUCCESS" | tee -a $logs_file
}

for package in $@
do
    echo "Going to install: ${package}"
    dnf install ${package} -y &>> logs_file
    validate $? "${package} installing"
done

