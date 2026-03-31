#!/bin/bash

echo "Criadno diretorios..."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Criando grupos de usuarios..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

useradd carlos -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Carlos Silva" -G GRP_ADM
useradd maria -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Maria Silva" -G GRP_ADM
useradd joao -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Joao Silva" -G GRP_ADM


useradd debora -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Debora Silva" -G GRP_VEN
useradd sebastiana -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Sebastiana Silva" -G GRP_VEN
useradd roberto -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Roberto Silva" -G GRP_VEN


useradd jose -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Jose Silva" -G GRP_SEC
useradd amanda -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Amanda Silva" -G GRP_SEC
useradd rogerio -m -s /bin/bash -p $(openssl passwd -6 Senha123) -c "Rogerio Silva" -G GRP_SEC



echo "Espicificando permissoes dos diretorios..."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chown 770 /adm
chown 770 /ven
chown 770 /sec
chown 777 /publico

echo "Fim..."
