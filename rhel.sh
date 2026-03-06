#!/bin/bash

# Script to enable EPEL and CentOS Stream repositories on RHEL 9
# Run as root

echo "Starting repository configuration..."

# Install EPEL repo
echo "Installing EPEL repository..."
wget -q https://dl.fedoraproject.org/pub/epel/9/Everything/x86_64/Packages/e/epel-release-9-10.el9.noarch.rpm -O /tmp/epel-release.rpm

dnf install -y /tmp/epel-release.rpm

# Create CentOS Stream repo file
echo "Creating CentOS Stream repository..."

cat <<EOF > /etc/yum.repos.d/centos-stream.repo
[centos-stream-baseos]
name=CentOS Stream 9 BaseOS
baseurl=https://mirror.stream.centos.org/9-stream/BaseOS/x86_64/os/
enabled=1
gpgcheck=0

[centos-stream-appstream]
name=CentOS Stream 9 AppStream
baseurl=https://mirror.stream.centos.org/9-stream/AppStream/x86_64/os/
enabled=1
gpgcheck=0
EOF

# Clean and refresh DNF cache
echo "Refreshing repository cache..."
dnf clean all
dnf makecache

# Show enabled repositories
echo "Enabled repositories:"
dnf repolist

echo "Repository configuration completed."
