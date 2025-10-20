#!/bin/bash

apt-get update
apt-get install -y wget 

curl -s https://api.github.com/repos/project-copacetic/copacetic/releases/latest \
| grep "browser_download_url.*linux_amd64.tar.gz" \
| grep -v -w "sbom" \
| cut -d : -f 2,3 \
| tr -d \" \
| wget -qi -
tar -xzf copa*
mv copa /usr/local/bin/copa

apt-get install wget gnupg
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | gpg --dearmor | tee /usr/share/keyrings/trivy.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb generic main" | tee -a /etc/apt/sources.list.d/trivy.list
apt-get update
apt-get install trivy

touch /tmp/finished