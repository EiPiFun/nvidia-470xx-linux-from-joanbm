#!/usr/bin/sh

if [ $# -gt 0 ];then

NVIDIA_DRIVER_RUN_LOCATION=$1

PATCH_PATH=$(pwd)

rm -rf /tmp/nvidia-driver-470/
sh $NVIDIA_DRIVER_RUN_LOCATION --extract-only --target /tmp/nvidia-driver-470/

cd /tmp/nvidia-driver-470/kernel/

for i in $(ls $PATCH_PATH/patches/*.patch);do
patch -p 1 -i $i
done

echo
echo 'Now, manually run "sudo /tmp/nvidia-driver-470/nvidia-installer" to install'

else

echo "Please specify the location of nvidia driver run file"

fi


