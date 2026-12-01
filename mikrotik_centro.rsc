# =====================================================
# SISTEMA DE CORTES Y ANCHO DE BANDA - CENTRO
# RouterOS 7 | Actualizado: 30/11/2026 20:56:36
# H=DOWNLOAD, I=UPLOAD | max-limit=UPLOAD/DOWNLOAD
# Clientes por MAC se resuelven mediante DHCP del propio router.
# =====================================================

# --- ACTUALIZAR CLIENTES CORTADOS Y REGLAS DE AVISO ---
/ip proxy set enabled=yes port=8080 cache-on-disk=no;
/ip firewall address-list remove [find where list="CLIENTES_CORTADOS"];
/ip proxy access remove [find where comment~"^CORTE_AVISO_"];
/ip firewall filter remove [find where comment~"CORTE_MAC"];
/ip firewall filter remove [find where comment="CORTE_IP_ORIGEN"];
/ip firewall filter remove [find where comment="CORTE_IP_DESTINO"];
:local natCorte [/ip firewall nat find where comment="CORTE_REDIRECCION_HTTP"];
:if ([:len $natCorte] = 0) do={
  /ip firewall nat add chain=dstnat src-address-list=CLIENTES_CORTADOS protocol=tcp dst-port=80 action=redirect to-ports=8080 comment="CORTE_REDIRECCION_HTTP";
} else={ /ip firewall nat set $natCorte chain=dstnat src-address-list=CLIENTES_CORTADOS protocol=tcp dst-port=80 action=redirect to-ports=8080; }
:do { /ip firewall nat move [find where comment="CORTE_REDIRECCION_HTTP"] destination=0 } on-error={};
/ip firewall filter remove [find where comment="CORTE_PROXY_INPUT"];
/ip firewall filter add chain=input in-interface-list=LAN protocol=tcp dst-port=8080 action=accept comment="CORTE_PROXY_INPUT";
:do { /ip firewall filter move [find where comment="CORTE_PROXY_INPUT"] destination=0 } on-error={};
:do { /ip firewall address-list add address=192.168.1.46 list="CLIENTES_CORTADOS" comment="CORTE_IP_1 Fila2 | corte 30/11/2026 20:55" } on-error={};
:do { /ip proxy access add src-address=192.168.1.46 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_1" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.46"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.32 list="CLIENTES_CORTADOS" comment="CORTE_IP_2 Fila3 | corte 28/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.32 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_2" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.32"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.33 list="CLIENTES_CORTADOS" comment="CORTE_IP_3 Fila4 | corte 28/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.33 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_3" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.33"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.34 list="CLIENTES_CORTADOS" comment="CORTE_IP_4 Fila5 | corte 28/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.34 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_4" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.34"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.35 list="CLIENTES_CORTADOS" comment="CORTE_IP_5 Fila6 | corte 28/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.35 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_5" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.35"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.74 list="CLIENTES_CORTADOS" comment="CORTE_IP_6 Fila7 | corte 30/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.74 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_6" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.74"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.70 list="CLIENTES_CORTADOS" comment="CORTE_IP_7 Fila8 | corte 30/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.70 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_7" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.70"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.43 list="CLIENTES_CORTADOS" comment="CORTE_IP_8 Fila9 | corte 07/11/2026 08:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.43 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_8" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.43"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.72 list="CLIENTES_CORTADOS" comment="CORTE_IP_9 Fila10 | corte 28/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.72 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_9" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.72"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.41 list="CLIENTES_CORTADOS" comment="CORTE_IP_10 Fila11 | corte 28/11/2026 16:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.41 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_10" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.41"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.71 list="CLIENTES_CORTADOS" comment="CORTE_IP_11 Fila12 | corte 28/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.71 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_11" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.71"] } on-error={};
:do { /ip firewall address-list add address=192.168.1.44 list="CLIENTES_CORTADOS" comment="CORTE_IP_12 Fila13 | corte 28/11/2026 12:00" } on-error={};
:do { /ip proxy access add src-address=192.168.1.44 action=redirect action-data="https://www.sistemhouse.com/p/cortes.html" comment="CORTE_AVISO_IP_12" } on-error={};
:do { /ip firewall connection remove [find where src-address~"192.168.1.44"] } on-error={};

# --- REGLAS DE FIREWALL PARA CLIENTES CORTADOS ---
/ip firewall filter remove [find where comment~"^CORTE_PERMITIR_"];
/ip firewall filter remove [find where comment="CORTE_BLOQUEO_GENERAL"];
/ip firewall filter add chain=forward src-address-list=CLIENTES_CORTADOS protocol=udp dst-port=53 action=accept comment="CORTE_PERMITIR_DNS_UDP";
/ip firewall filter add chain=forward src-address-list=CLIENTES_CORTADOS protocol=tcp dst-port=53 action=accept comment="CORTE_PERMITIR_DNS_TCP";
/ip firewall filter add chain=forward src-address-list=CLIENTES_CORTADOS protocol=tcp dst-port=443 tls-host="www.sistemhouse.com" action=accept comment="CORTE_PERMITIR_AVISO_HTTPS";
/ip firewall filter add chain=forward src-address-list=CLIENTES_CORTADOS action=drop comment="CORTE_BLOQUEO_GENERAL";
:do { /ip firewall filter move [find where comment="CORTE_BLOQUEO_GENERAL"] destination=0 } on-error={};
:do { /ip firewall filter move [find where comment="CORTE_PERMITIR_AVISO_HTTPS"] destination=0 } on-error={};
:do { /ip firewall filter move [find where comment="CORTE_PERMITIR_DNS_TCP"] destination=0 } on-error={};
:do { /ip firewall filter move [find where comment="CORTE_PERMITIR_DNS_UDP"] destination=0 } on-error={};
:do { /ip firewall filter move [find where comment~"^CORTE_MAC_SIN_DHCP"] destination=0 } on-error={};


# --- ANCHO DE BANDA: LISTA AUXILIAR PARA EXCLUIR DE FASTTRACK ---
/ip firewall address-list remove [find list="BW_CLIENTES" comment="BW_AUTO_centro"];

# --- LIMPIEZA DE COLAS OBSOLETAS DE ESTE ROUTER ---
/queue simple remove [find where comment="BW_AUTO_centro"];

# --- FIN DE CONFIGURACION ---
