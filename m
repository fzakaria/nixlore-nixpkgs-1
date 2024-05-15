From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix issue in config generation on lqx kernel
Date: Wed, 15 May 2024 03:03:08 +0000
Message-ID: <311793.c2111493021@nixpkgs.nixlore.dev>
In-Reply-To: <311793@nixpkgs.nixlore.dev>
References: <311793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311793#issuecomment-2111493021
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311793` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- linuxKernel.packages.linux_lqx.can-isotp
- linuxKernel.packages.linux_lqx.dddvb
- linuxKernel.packages.linux_lqx.drbd
- linuxKernel.packages.linux_lqx.ixgbevf
- linuxKernel.packages.linux_lqx.lkrg
- linuxKernel.packages.linux_lqx.mxu11x0
- linuxKernel.packages.linux_lqx.ndiswrapper
- linuxKernel.packages.linux_lqx.nvidiabl
- linuxKernel.packages.linux_lqx.phc-intel
- linuxKernel.packages.linux_lqx.r8125
- linuxKernel.packages.linux_lqx.r8168
- linuxKernel.packages.linux_lqx.rtl8188eus-aircrack
- linuxKernel.packages.linux_lqx.rust-out-of-tree-module
- linuxKernel.packages.linux_lqx.sysdig
- linuxKernel.packages.linux_lqx.zfs_2_1

  15 packages failed to build:

- linuxKernel.packages.linux_lqx.cryptodev
- linuxKernel.packages.linux_lqx.ena
- linuxKernel.packages.linux_lqx.gasket
- linuxKernel.packages.linux_lqx.ipu6-drivers
- linuxKernel.packages.linux_lqx.isgx
- linuxKernel.packages.linux_lqx.ivsc-driver
- linuxKernel.packages.linux_lqx.kvdo
- linuxKernel.packages.linux_lqx.lttng-modules
- linuxKernel.packages.linux_lqx.mba6x_bl
- linuxKernel.packages.linux_lqx.mbp2018-bridge-drv
- linuxKernel.packages.linux_lqx.rtl88x2bu
- linuxKernel.packages.linux_lqx.shufflecake
- linuxKernel.packages.linux_lqx.shufflecake.bin
- linuxKernel.packages.linux_lqx.system76-acpi
- linuxKernel.packages.linux_lqx.vendor-reset

  89 packages built:

- linuxKernel.kernels.linux_lqx
- linuxKernel.kernels.linux_lqx.dev
- linuxKernel.packages.linux_lqx.acpi_call
- linuxKernel.packages.linux_lqx.akvcam
- linuxKernel.packages.linux_lqx.apfs
- linuxKernel.packages.linux_lqx.asus-ec-sensors
- linuxKernel.packages.linux_lqx.asus-wmi-sensors
- linuxKernel.packages.linux_lqx.ax99100
- linuxKernel.packages.linux_lqx.batman_adv
- linuxKernel.packages.linux_lqx.bbswitch
- linuxKernel.packages.linux_lqx.broadcom_sta
- linuxKernel.packages.linux_lqx.ch9344
- linuxKernel.packages.linux_lqx.chipsec
- linuxKernel.packages.linux_lqx.chipsec.dist
- linuxKernel.packages.linux_lqx.ddcci-driver
- linuxKernel.packages.linux_lqx.decklink
- linuxKernel.packages.linux_lqx.digimend
- linuxKernel.packages.linux_lqx.dpdk-kmods
- linuxKernel.packages.linux_lqx.evdi
- linuxKernel.packages.linux_lqx.facetimehd
- linuxKernel.packages.linux_lqx.fanout
- linuxKernel.packages.linux_lqx.framework-laptop-kmod
- linuxKernel.packages.linux_lqx.fwts-efi-runtime
- linuxKernel.packages.linux_lqx.gcadapter-oc-kmod
- linuxKernel.packages.linux_lqx.hid-ite8291r3
- linuxKernel.packages.linux_lqx.hid-tmff2
- linuxKernel.packages.linux_lqx.it87
- linuxKernel.packages.linux_lqx.ithc
- linuxKernel.packages.linux_lqx.jool
- linuxKernel.packages.linux_lqx.kvmfr
- linuxKernel.packages.linux_lqx.lenovo-legion-module
- linuxKernel.packages.linux_lqx.linux-gpib
- linuxKernel.packages.linux_lqx.liquidtux
- linuxKernel.packages.linux_lqx.mstflint_access
- linuxKernel.packages.linux_lqx.mwprocapture
- linuxKernel.packages.linux_lqx.nct6687d
- linuxKernel.packages.linux_lqx.netatop
- linuxKernel.packages.linux_lqx.new-lg4ff
- linuxKernel.packages.linux_lqx.nvidia_x11
- linuxKernel.packages.linux_lqx.nvidia_x11.bin
- linuxKernel.packages.linux_lqx.nvidia_x11.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_beta_open
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.openafs
- linuxKernel.packages.linux_lqx.openrazer
- linuxKernel.packages.linux_lqx.opensnitch-ebpf
- linuxKernel.packages.linux_lqx.prl-tools
- linuxKernel.packages.linux_lqx.qc71_laptop
- linuxKernel.packages.linux_lqx.rr-zen_workaround
- linuxKernel.packages.linux_lqx.rtl8189es
- linuxKernel.packages.linux_lqx.rtl8189fs
- linuxKernel.packages.linux_lqx.rtl8192eu
- linuxKernel.packages.linux_lqx.rtl8723ds
- linuxKernel.packages.linux_lqx.rtl8812au
- linuxKernel.packages.linux_lqx.rtl8814au
- linuxKernel.packages.linux_lqx.rtl8821au
- linuxKernel.packages.linux_lqx.rtl8821ce
- linuxKernel.packages.linux_lqx.rtl8821cu
- linuxKernel.packages.linux_lqx.rtl8852au
- linuxKernel.packages.linux_lqx.rtl8852bu
- linuxKernel.packages.linux_lqx.rtl88xxau-aircrack
- linuxKernel.packages.linux_lqx.rtw88
- linuxKernel.packages.linux_lqx.ryzen-smu
- linuxKernel.packages.linux_lqx.system76
- linuxKernel.packages.linux_lqx.system76-io
- linuxKernel.packages.linux_lqx.systemtap
- linuxKernel.packages.linux_lqx.tbs
- linuxKernel.packages.linux_lqx.tp_smapi
- linuxKernel.packages.linux_lqx.trelay
- linuxKernel.packages.linux_lqx.tuxedo-keyboard
- linuxKernel.packages.linux_lqx.v4l2loopback
- linuxKernel.packages.linux_lqx.v4l2loopback.bin
- linuxKernel.packages.linux_lqx.v86d
- linuxKernel.packages.linux_lqx.veikk-linux-driver
- linuxKernel.packages.linux_lqx.vhba
- linuxKernel.packages.linux_lqx.virtio_vmmci
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_lqx.virtualboxGuestAdditions
- linuxKernel.packages.linux_lqx.vmm_clock
- linuxKernel.packages.linux_lqx.vmware
- linuxKernel.packages.linux_lqx.xone
- linuxKernel.packages.linux_lqx.xpadneo
- linuxKernel.packages.linux_lqx.zenpower
- linuxKernel.packages.linux_lqx.zfs (linuxKernel.packages.linux_lqx.zfs_unstable)
