From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernels.linux_lqx: fix build by removing SCHED_CLASS_EXT option
Date: Mon, 16 Dec 2024 12:03:53 +0000
Message-ID: <365166.c2545447889@nixpkgs.nixlore.dev>
In-Reply-To: <365166@nixpkgs.nixlore.dev>
References: <365166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365166#issuecomment-2545447889
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365166`

---
### `x86_64-linux`

  :fast_forward: 38 packages marked as broken and skipped:

- linuxKernel.packages.linux_lqx.can-isotp
- linuxKernel.packages.linux_lqx.dddvb
- linuxKernel.packages.linux_lqx.isgx
- linuxKernel.packages.linux_lqx.ivsc-driver
- linuxKernel.packages.linux_lqx.ixgbevf
- linuxKernel.packages.linux_lqx.mxu11x0
- linuxKernel.packages.linux_lqx.ndiswrapper
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_lqx.nvidiabl
- linuxKernel.packages.linux_lqx.phc-intel
- linuxKernel.packages.linux_lqx.r8125
- linuxKernel.packages.linux_lqx.r8168
- linuxKernel.packages.linux_lqx.sysdig
- linuxKernel.packages.linux_lqx.tbs
- linuxKernel.packages.linux_lqx.zfs_2_1
- linuxPackages_lqx.can-isotp
- linuxPackages_lqx.dddvb
- linuxPackages_lqx.isgx
- linuxPackages_lqx.ivsc-driver
- linuxPackages_lqx.ixgbevf
- linuxPackages_lqx.mxu11x0
- linuxPackages_lqx.ndiswrapper
- linuxPackages_lqx.nvidia_x11_vulkan_beta
- linuxPackages_lqx.nvidia_x11_vulkan_beta.bin
- linuxPackages_lqx.nvidia_x11_vulkan_beta.firmware
- linuxPackages_lqx.nvidia_x11_vulkan_beta.lib32
- linuxPackages_lqx.nvidia_x11_vulkan_beta_open
- linuxPackages_lqx.nvidiabl
- linuxPackages_lqx.phc-intel
- linuxPackages_lqx.r8125
- linuxPackages_lqx.r8168
- linuxPackages_lqx.sysdig
- linuxPackages_lqx.tbs
- linuxPackages_lqx.zfs_2_1

  :x: 23 packages failed to build:

- linuxPackages_lqx.asus-ec-sensors (linuxKernel.packages.linux_lqx.asus-ec-sensors)
- linuxPackages_lqx.ax99100 (linuxKernel.packages.linux_lqx.ax99100)
- linuxPackages_lqx.digimend (linuxKernel.packages.linux_lqx.digimend)
- linuxPackages_lqx.fwts-efi-runtime (linuxKernel.packages.linux_lqx.fwts-efi-runtime)
- linuxPackages_lqx.hid-tmff2 (linuxKernel.packages.linux_lqx.hid-tmff2)
- linuxPackages_lqx.ithc (linuxKernel.packages.linux_lqx.ithc)
- linuxPackages_lqx.linux-gpib (linuxKernel.packages.linux_lqx.linux-gpib)
- linuxPackages_lqx.liquidtux (linuxKernel.packages.linux_lqx.liquidtux)
- linuxPackages_lqx.lttng-modules (linuxKernel.packages.linux_lqx.lttng-modules)
- linuxPackages_lqx.mba6x_bl (linuxKernel.packages.linux_lqx.mba6x_bl)
- linuxPackages_lqx.mbp2018-bridge-drv (linuxKernel.packages.linux_lqx.mbp2018-bridge-drv)
- linuxPackages_lqx.mwprocapture (linuxKernel.packages.linux_lqx.mwprocapture)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_lqx.qc71_laptop (linuxKernel.packages.linux_lqx.qc71_laptop)
- linuxPackages_lqx.rtl8189es (linuxKernel.packages.linux_lqx.rtl8189es)
- linuxPackages_lqx.rtl8189fs (linuxKernel.packages.linux_lqx.rtl8189fs)
- linuxPackages_lqx.rtl8192eu (linuxKernel.packages.linux_lqx.rtl8192eu)
- linuxPackages_lqx.rtl8821au (linuxKernel.packages.linux_lqx.rtl8821au)
- linuxPackages_lqx.system76 (linuxKernel.packages.linux_lqx.system76)
- linuxPackages_lqx.system76-acpi (linuxKernel.packages.linux_lqx.system76-acpi)
- linuxPackages_lqx.universal-pidff (linuxKernel.packages.linux_lqx.universal-pidff)
- linuxPackages_lqx.veikk-linux-driver (linuxKernel.packages.linux_lqx.veikk-linux-driver)
- linuxPackages_lqx.vendor-reset (linuxKernel.packages.linux_lqx.vendor-reset)

  :white_check_mark: 95 packages built:

- linux_lqx (linuxPackages_lqx.kernel)
- linux_lqx.dev (linuxPackages_lqx.kernel.dev)
- linuxPackages_lqx.acpi_call (linuxKernel.packages.linux_lqx.acpi_call)
- linuxPackages_lqx.akvcam (linuxKernel.packages.linux_lqx.akvcam)
- linuxPackages_lqx.amneziawg (linuxKernel.packages.linux_lqx.amneziawg)
- linuxPackages_lqx.apfs (linuxKernel.packages.linux_lqx.apfs)
- linuxPackages_lqx.asus-wmi-sensors (linuxKernel.packages.linux_lqx.asus-wmi-sensors)
- linuxPackages_lqx.batman_adv (linuxKernel.packages.linux_lqx.batman_adv)
- linuxPackages_lqx.bbswitch (linuxKernel.packages.linux_lqx.bbswitch)
- linuxPackages_lqx.broadcom_sta (linuxKernel.packages.linux_lqx.broadcom_sta)
- linuxPackages_lqx.ch9344 (linuxKernel.packages.linux_lqx.ch9344)
- linuxPackages_lqx.chipsec (linuxKernel.packages.linux_lqx.chipsec)
- linuxPackages_lqx.chipsec.dist (linuxKernel.packages.linux_lqx.chipsec.dist)
- linuxPackages_lqx.corefreq (linuxKernel.packages.linux_lqx.corefreq)
- linuxPackages_lqx.cryptodev (linuxKernel.packages.linux_lqx.cryptodev)
- linuxPackages_lqx.ddcci-driver (linuxKernel.packages.linux_lqx.ddcci-driver)
- linuxPackages_lqx.decklink (linuxKernel.packages.linux_lqx.decklink)
- linuxPackages_lqx.deepin-anything-module (linuxKernel.packages.linux_lqx.deepin-anything-module)
- linuxPackages_lqx.dpdk-kmods (linuxKernel.packages.linux_lqx.dpdk-kmods)
- linuxPackages_lqx.drbd (linuxKernel.packages.linux_lqx.drbd)
- linuxPackages_lqx.ena (linuxKernel.packages.linux_lqx.ena)
- linuxPackages_lqx.evdi (linuxKernel.packages.linux_lqx.evdi)
- linuxPackages_lqx.facetimehd (linuxKernel.packages.linux_lqx.facetimehd)
- linuxPackages_lqx.fanout (linuxKernel.packages.linux_lqx.fanout)
- linuxPackages_lqx.framework-laptop-kmod (linuxKernel.packages.linux_lqx.framework-laptop-kmod)
- linuxPackages_lqx.gasket (linuxKernel.packages.linux_lqx.gasket)
- linuxPackages_lqx.gcadapter-oc-kmod (linuxKernel.packages.linux_lqx.gcadapter-oc-kmod)
- linuxPackages_lqx.hid-ite8291r3 (linuxKernel.packages.linux_lqx.hid-ite8291r3)
- linuxPackages_lqx.hid-t150 (linuxKernel.packages.linux_lqx.hid-t150)
- linuxPackages_lqx.hpuefi-mod (linuxKernel.packages.linux_lqx.hpuefi-mod)
- linuxPackages_lqx.ipu6-drivers (linuxKernel.packages.linux_lqx.ipu6-drivers)
- linuxPackages_lqx.it87 (linuxKernel.packages.linux_lqx.it87)
- linuxPackages_lqx.jool (linuxKernel.packages.linux_lqx.jool)
- linuxPackages_lqx.kvmfr (linuxKernel.packages.linux_lqx.kvmfr)
- linuxPackages_lqx.lenovo-legion-module (linuxKernel.packages.linux_lqx.lenovo-legion-module)
- linuxPackages_lqx.lkrg (linuxKernel.packages.linux_lqx.lkrg)
- linuxPackages_lqx.msi-ec (linuxKernel.packages.linux_lqx.msi-ec)
- linuxPackages_lqx.mstflint_access (linuxKernel.packages.linux_lqx.mstflint_access)
- linuxPackages_lqx.nct6687d (linuxKernel.packages.linux_lqx.nct6687d)
- linuxPackages_lqx.netatop (linuxKernel.packages.linux_lqx.netatop)
- linuxPackages_lqx.new-lg4ff (linuxKernel.packages.linux_lqx.new-lg4ff)
- linuxPackages_lqx.nullfs (linuxKernel.packages.linux_lqx.nullfs)
- linuxPackages_lqx.nvidia_x11 (linuxKernel.packages.linux_lqx.nvidia_x11 ,linuxPackages_lqx.nvidia_x11_beta)
- linuxPackages_lqx.nvidia_x11.bin (linuxKernel.packages.linux_lqx.nvidia_x11.bin ,linuxPackages_lqx.nvidia_x11_beta.bin)
- linuxPackages_lqx.nvidia_x11.firmware (linuxKernel.packages.linux_lqx.nvidia_x11.firmware ,linuxPackages_lqx.nvidia_x11_beta.firmware)
- linuxPackages_lqx.nvidia_x11.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11.lib32 ,linuxPackages_lqx.nvidia_x11_beta.lib32)
- linuxPackages_lqx.nvidia_x11_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_beta_open ,linuxPackages_lqx.nvidia_x11_stable_open)
- linuxPackages_lqx.nvidia_x11_legacy535 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535)
- linuxPackages_lqx.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.bin)
- linuxPackages_lqx.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.firmware)
- linuxPackages_lqx.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.lib32)
- linuxPackages_lqx.nvidia_x11_production (linuxKernel.packages.linux_lqx.nvidia_x11_production)
- linuxPackages_lqx.nvidia_x11_production.bin (linuxKernel.packages.linux_lqx.nvidia_x11_production.bin)
- linuxPackages_lqx.nvidia_x11_production.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_production.firmware)
- linuxPackages_lqx.nvidia_x11_production.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_production.lib32)
- linuxPackages_lqx.nvidia_x11_production_open (linuxKernel.packages.linux_lqx.nvidia_x11_production_open)
- linuxPackages_lqx.openafs (linuxKernel.packages.linux_lqx.openafs ,linuxPackages_lqx.openafs_1_8)
- linuxPackages_lqx.openrazer (linuxKernel.packages.linux_lqx.openrazer)
- linuxPackages_lqx.opensnitch-ebpf (linuxKernel.packages.linux_lqx.opensnitch-ebpf)
- linuxPackages_lqx.rr-zen_workaround (linuxKernel.packages.linux_lqx.rr-zen_workaround)
- linuxPackages_lqx.rtl8188eus-aircrack (linuxKernel.packages.linux_lqx.rtl8188eus-aircrack)
- linuxPackages_lqx.rtl8723ds (linuxKernel.packages.linux_lqx.rtl8723ds)
- linuxPackages_lqx.rtl8812au (linuxKernel.packages.linux_lqx.rtl8812au)
- linuxPackages_lqx.rtl8814au (linuxKernel.packages.linux_lqx.rtl8814au)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_lqx.rtl8821cu (linuxKernel.packages.linux_lqx.rtl8821cu)
- linuxPackages_lqx.rtl8852au (linuxKernel.packages.linux_lqx.rtl8852au)
- linuxPackages_lqx.rtl8852bu (linuxKernel.packages.linux_lqx.rtl8852bu)
- linuxPackages_lqx.rtl88x2bu (linuxKernel.packages.linux_lqx.rtl88x2bu)
- linuxPackages_lqx.rtl88xxau-aircrack (linuxKernel.packages.linux_lqx.rtl88xxau-aircrack)
- linuxPackages_lqx.rtw88 (linuxKernel.packages.linux_lqx.rtw88)
- linuxPackages_lqx.rust-out-of-tree-module (linuxKernel.packages.linux_lqx.rust-out-of-tree-module)
- linuxPackages_lqx.ryzen-smu (linuxKernel.packages.linux_lqx.ryzen-smu)
- linuxPackages_lqx.shufflecake (linuxKernel.packages.linux_lqx.shufflecake)
- linuxPackages_lqx.shufflecake.bin (linuxKernel.packages.linux_lqx.shufflecake.bin)
- linuxPackages_lqx.system76-io (linuxKernel.packages.linux_lqx.system76-io)
- linuxPackages_lqx.systemtap (linuxKernel.packages.linux_lqx.systemtap)
- linuxPackages_lqx.tp_smapi (linuxKernel.packages.linux_lqx.tp_smapi)
- linuxPackages_lqx.trelay (linuxKernel.packages.linux_lqx.trelay)
- linuxPackages_lqx.tuxedo-drivers (linuxKernel.packages.linux_lqx.tuxedo-drivers)
- linuxPackages_lqx.v4l2loopback (linuxKernel.packages.linux_lqx.v4l2loopback)
- linuxPackages_lqx.v4l2loopback.bin (linuxKernel.packages.linux_lqx.v4l2loopback.bin)
- linuxPackages_lqx.v86d (linuxKernel.packages.linux_lqx.v86d)
- linuxPackages_lqx.vhba (linuxKernel.packages.linux_lqx.vhba)
- linuxPackages_lqx.virtio_vmmci (linuxKernel.packages.linux_lqx.virtio_vmmci)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_lqx.vmm_clock (linuxKernel.packages.linux_lqx.vmm_clock)
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_lqx.xpadneo (linuxKernel.packages.linux_lqx.xpadneo)
- linuxPackages_lqx.zenergy (linuxKernel.packages.linux_lqx.zenergy)
- linuxPackages_lqx.zenpower (linuxKernel.packages.linux_lqx.zenpower)
- linuxPackages_lqx.zfs (linuxKernel.packages.linux_lqx.zfs ,linuxPackages_lqx.zfs_2_2)
- linuxPackages_lqx.zfs_unstable (linuxKernel.packages.linux_lqx.zfs_unstable)
