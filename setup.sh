#!/bin/bash

set -e

# Detect which distribution the instance is running 
if [ -f /etc/debian_version ]; #Ubuntu 
  then 
  apt update -y 
  apt install -y python3 python3-pip git 
  cd /home/ubuntu 

elif [ -f /etc/redhat-release ]; #RHEL
  then 
  yum update -y 
  yum install -y python3 python3-pip git 
  cd /home/ec2-user

else #Amazon Linux 2 
  amazon-linux-extras enable python3.8 
  yum install -y python3.8 python3-pip git 
  cd /home/ec2-user 

fi

# Clone repo 
cd /home/ec2-user || cd /home/ubuntu 
git clone https://github.com/gad0788/docker-resume-app.git 
cd docker-resume-app

# Install Python dependencies 
pip3 install -r requirements.txt 

# Run Flask app on all interfaces 
nohup python3 app.py --host=0.0.0.0 --port=5000 > app.log 2>&1 &