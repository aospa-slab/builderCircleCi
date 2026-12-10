echo "compile kernel start"
set -x
git config --global user.email "tester@localhost"
git config --global user.name "Tester"
set +x

sudo modprobe zram
echo 30G | sudo tee /sys/block/zram0/disksize
sudo mkswap /dev/zram0
sudo swapon /dev/zram0

# wget -O AndroidOne-fog-OTA-20260103-1217.zip https://phoenixnap.dl.sourceforge.net/project/dv-work/rom/AndroidOne-fog-OTA-20260103-1217.zip?viasf=1
#wget https://github.com/SourceLab081/files/raw/refs/heads/main/uploadToGithub.sh
export DEBIAN_FRONTEND=noninteractive
#echo "restart no" | sudo tee /etc/needrestart/needrestart.conf
sudo apt-get update
#sudo apt-get -y upgrade
sudo apt install -y libc++-dev zstd bzip2 build-essential git bc kmod cpio flex cpio libncurses5-dev bison libssl-dev libelf-dev curl zip unzip 
#curl https://github.com/SourceLab081/files/raw/refs/heads/main/build_kernel.sh | bash
wget -O build_kernel.sh https://github.com/aospa-slab/builderCircleCi/raw/refs/heads/main/build_kernel.sh
#export kernel_src="--depth=1 -b fog-new https://github.com/SourceLab081/greenforce"
#export kernel_src="--depth=1 -b fog https://github.com/SourceLab081/hybris_kernel"
#export kernel_src="--depth=1 -b fog https://github.com/online0code/halium_kernel"
#export kernel_src="--depth=1 -b main-a16-sm8250-base-ksun-susfs https://github.com/SourceLab081/sm6225-main" 
#main-a16-sm8250-base
#main-a16-sm8250-base-ksun-susfs 
# bpf_gf-fog/arch/arm64/configs/vendor/fog-halium_defconfig
#export config="vendor/xiaomi/fog.config"
export config="vendor/fog2-perf_defconfig"
export variant="calcite"
#export eva="no" neutron="yes" proton="no" GIT_SUBMODULES="no" KSUN_SUSFS="no" PATCH_SUSFS="no" fromFile="no" halium="no"
export neutron_clang="yes"
#/SourceLab081/greenforce/blob/bpf_gf-fog
export branch="calcite-motregen" repo="aospa-slab/kernel_fog"
#export branch="main-a16-sm8250-base" repo="SourceLab081/sm6225-main"
#branch="main-a17-sm8250-base-bakasu"

if [ "$GIT_SUBMODULES" = "yes" ]; then
     export kernel_src=" --recurse-submodules " 
else
     export kernel_src="" 
fi

export kernel_src+="--depth 1 -b $branch https://github.com/$repo"
#export kernel_src="--depth=1 -b fog-new2 https://github.com/SourceLab081/sm6225-main"
# bpf_gf-fog https://github.com/SourceLab081/greenforce 
#export config="vendor/fog-hybris_defconfig-sfos"
#export config="vendor/fog-droidian_defconfig"
#export kernel_src="--depth=1 -b fog https://github.com/SourceLab081/halium_kernel"
 # circleci 32
 #wget https://github.com/SourceLab081/uploadz/releases/download/v0.2.2/hybris_kernel_origFog-src.zip
 #export file_src="hybris_kernel_origFog-src.zip"

bash build_kernel.sh

 echo "end"
