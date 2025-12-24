#!/bin/bash
set -e

apt update -y
apt install -y apache2

systemctl start apache2
systemctl enable apache2

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
  <title>ClouterTech Interview</title>
</head>
<body>
  <h1>Adekoya Oluwaseun Adeniji</h1>
</body>
</html>
EOF
