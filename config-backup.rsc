# 2026-11-07 21:03:45 by RouterOS 7.19.6
# software id = WM9I-LNPV
#
# model = L41G-2axD
# serial number = HM30BAAYR5E
/interface bridge
add name=bridge-lan
/interface pppoe-client
add add-default-route=yes disabled=no interface=ether1 name=pppoe-out1 \
    use-peer-dns=yes user=cheh_180353
/ip pool
add name=lan-pool ranges=192.168.1.10-192.168.1.254
/ip dhcp-server
add address-pool=lan-pool interface=bridge-lan name=lan-dhcp
/interface bridge port
add bridge=bridge-lan interface=ether2
add bridge=bridge-lan interface=ether3
add bridge=bridge-lan interface=ether4
/ip address
add address=192.168.1.1/24 interface=bridge-lan network=192.168.1.0
/ip dhcp-server lease
add address=192.168.1.99 client-id=1:d8:44:89:56:9e:d3 mac-address=\
    D8:44:89:56:9E:D3 server=lan-dhcp
/ip dhcp-server network
add address=192.168.1.0/24 dns-server=192.168.1.1 gateway=192.168.1.1
/ip dns
set allow-remote-requests=yes servers=8.8.8.8,1.1.1.1
/ip firewall filter
add action=accept chain=forward comment="Allow established/related" \
    connection-state=established,related,untracked
add action=drop chain=forward comment="Drop invalid" connection-state=invalid
add action=accept chain=forward comment="LAN to Internet" \
    connection-nat-state=!dstnat connection-state=new in-interface=bridge-lan
add action=drop chain=forward comment="Drop all other forward"
add action=accept chain=input comment="Input established/related" \
    connection-state=established,related,untracked
add action=drop chain=input comment="Input invalid" connection-state=invalid
add action=accept chain=input comment="LAN to router" in-interface=bridge-lan
add action=drop chain=input comment="Drop all other input"
/ip firewall nat
add action=masquerade chain=srcnat comment="LAN to Internet" out-interface=\
    pppoe-out1
/system clock
set time-zone-name=Europe/Moscow
