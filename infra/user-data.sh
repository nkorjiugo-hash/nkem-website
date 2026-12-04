#!/bin/bash
dnf install -y nginx git
git clone https://github.com/<his-username>/nkem-website.git /opt/site
cp -r /opt/site/site/* /usr/share/nginx/html/
# Fill in which server and AZ served the page
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone)
sed -i "s/__INSTANCE_ID__/$ID/; s/__AZ__/$AZ/" /usr/share/nginx/html/index.html
echo OK > /usr/share/nginx/html/health
systemctl enable --now nginx
