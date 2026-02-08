#!/bin/bash
# INSTALADOR OFICIAL THE FENIX NETWORK

# 1. Dependencias
apt update && apt install unzip python3-pip wget -y
systemctl stop v2ray 2>/dev/null

# 2. Descargar tu clon (El ZIP que ya subiste)
wget -O /root/fenix_system.zip https://github.com/eduardleetch-svg/TheFenixNetwork/raw/main/fenix_system.zip

# 3. Limpiar y Descomprimir
rm -rf /root/FENIX_BACKUP
unzip -o /root/fenix_system.zip -d /root/
cd /root/FENIX_BACKUP/

# 4. Mover archivos a sus rutas reales
cp -rf v2ray /usr/bin/
mkdir -p /etc/v2ray
cp -rf v2ray/config.json /etc/v2ray/ 2>/dev/null
# Aquí movemos la carpeta del menú a los paquetes de Python
cp -rf v2ray_util /usr/local/lib/python3.10/dist-packages/

# 5. Crear el comando 'vp' funcional
chmod +x /usr/bin/v2ray/v2ray
echo -e '#!/usr/bin/python3\nfrom v2ray_util.main import menu\nimport sys\nif __name__ == "__main__":\n    sys.exit(menu())' > /usr/bin/vp
chmod +x /usr/bin/vp

# 6. Servicio del sistema
cat <<EOF > /etc/systemd/system/v2ray.service
[Unit]
Description=V2Ray Service By Fenix
After=network.target
[Service]
Type=simple
User=root
ExecStart=/usr/bin/v2ray/v2ray run -c /etc/v2ray/config.json
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable v2ray --now
hash -r

echo "-------------------------------------------------------"
echo "  SISTEMA FÉNIX PRO: INSTALADO DESDE CLON"
echo "  Escribe 'vp' para iniciar."
echo "-------------------------------------------------------"

