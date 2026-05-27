#!/bin/bash
echo "=== Starting DVWA Setup ==="

pkg update -y && pkg upgrade -y

pkg install -y php php-apache mariadb apache2 git curl wget python

mysqld_safe &
sleep 5

mysql -u root << 'SQLEOF'
CREATE DATABASE IF NOT EXISTS dvwa;
CREATE USER IF NOT EXISTS 'dvwa'@'localhost' IDENTIFIED BY 'p@ssw0rd';
GRANT ALL PRIVILEGES ON dvwa.* TO 'dvwa'@'localhost';
FLUSH PRIVILEGES;
EXIT;
SQLEOF

cd $PREFIX/share/apache2/default-site/htdocs/
git clone https://github.com/digininja/DVWA.git
cd DVWA
cp config/config.inc.php.dist config/config.inc.php

apachectl start

echo "=== DONE! Buka browser: http://localhost:8080/DVWA/setup.php ==="
