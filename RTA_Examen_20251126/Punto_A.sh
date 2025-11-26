echo "crear particiones"
sudo parted /dev/sdc --script mklabel gpt
sudo parted /dev/sdc --script mkpart primary 0% 100%

sudo parted /dev/sdd --script mklabel gpt
sudo parted /dev/sdd --script mkpart primary 0% 100%

echo "inicializar pv"

sudo pvcreate /dev/sdc1
sudo pvcreate /dev/sdd1

echo "crear vg"

sudo vgcreate vg_datos /dev/sdc1 /dev/sdd1

echo "crear lv"

sudo lvcreate -L 10M -n lv_docker vg_datos

sudo lvcreate -L 1500M -n lv_multimedia vg_datos

sudo lvcreate -L 512M -n lv_swap vg_datos

echo "formatear volumenes"

sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_multimedia
sudo mkswap /dev/vg_datos/lv_swap

echo "puntos de montaje"

sudo mkdir -p /var/lib/docker
sudo mkdir -p /Multimedia

echo "montar volumenes"

sudo mount /dev/vg_datos/lv_docker /var/lib/docker
sudo mount /dev/vg_datos/lv_multimedia /Multimedia
sudo swapon /dev/vg_datos/lv_swap

echo "fstab"

echo "/dev/vg_datos/lv_docker /var/lib/docker ext4 defaults 0 2" | sudo tee -a /etc/fstab
echo "/dev/vg_datos/lv_multimedia /Multimedia ext4 defaults 0 2" | sudo tee -a /etc/fstab
echo "/dev/vg_datos/lv_swap none swap sw 0 0" | sudo tee -a /etc/fstab

echo "reiniciar docker"

sudo systemctl restart docker || true
sudo systemctl status docker || true


echo
