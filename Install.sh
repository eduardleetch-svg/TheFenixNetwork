#!/bin/bash
# INSTALADOR OFICIAL THE FENIX NETWORK

# 1. Dependencias
apt update && apt install unzip python3-pip wget -y
systemctl stop v2ray 2>/dev/null

# 2. Descargar tu clon (El ZIP que ya subiste)
wget -qO /root/fenix_system.zip https://github.com/eduardleetch-svg/TheFenixNetwork/raw/main/fenix_system.zip

# 3. Limpiar y Descomprimir
rm -rf /root/FENIX_BACKUP
unzip -o /root/fenix_system.zip -d /root/
cd /root/FENIX_BACKUP/ || exit

# 4. Mover archivos a sus rutas reales
# Si v2ray es carpeta, movemos su contenido
cp -rf v2ray /usr/bin/
mkdir -p /etc/v2ray
[ -f "/usr/bin/v2ray/config.json" ] && cp -rf /usr/bin/v2ray/config.json /etc/v2ray/
# Movemos el menú parchado a Python
cp -rf v2ray_util /usr/local/lib/python3.10/dist-packages/

# 5. Crear el comando 'vp' funcional (Lanzador directo)
chmod +x /usr/bin/v2ray/v2ray
echo -e '#!/usr/bin/python3\nfrom v2ray_util.main import menu\nimport sys\nif __name__ == "__main__":\n    sys.exit(menu())' > /usr/bin/vp
chmod +x /usr/bin/vp

# 6. Servicio del sistema (Tu ADN ganador)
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

# 7. Limpieza final y arranque
systemctl daemon-reload
systemctl enable v2ray --now
hash -r

echo "-------------------------------------------------------"
echo "  SISTEMA FÉNIX PRO: INSTALADO DESDE CLON"
echo "  Escribe 'vp' para iniciar."
echo "-------------------------------------------------------"
