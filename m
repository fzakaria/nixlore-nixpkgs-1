From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-05-22
Date: Sat, 24 May 2025 20:44:22 +0000
Message-ID: <409889.c2907014157@nixpkgs.nixlore.dev>
In-Reply-To: <409889@nixpkgs.nixlore.dev>
References: <409889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409889#issuecomment-2907014157
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409889`
Commit: `b8f2e866e7db02a91bc9e0c66b964c81c94c4c9e`

---
### `x86_64-linux`

  :fast_forward: 70 packages marked as broken and skipped:

- linuxKernel.packages.linux_xanmod.can-isotp
- linuxKernel.packages.linux_xanmod.dddvb
- linuxKernel.packages.linux_xanmod.intel-speed-select
- linuxKernel.packages.linux_xanmod.isgx
- linuxKernel.packages.linux_xanmod.ivsc-driver
- linuxKernel.packages.linux_xanmod.ixgbevf
- linuxKernel.packages.linux_xanmod.mxu11x0
- linuxKernel.packages.linux_xanmod.ndiswrapper
- linuxKernel.packages.linux_xanmod.nvidiabl
- linuxKernel.packages.linux_xanmod.phc-intel
- linuxKernel.packages.linux_xanmod.r8168
- linuxKernel.packages.linux_xanmod_latest.can-isotp
- linuxKernel.packages.linux_xanmod_latest.dddvb
- linuxKernel.packages.linux_xanmod_latest.intel-speed-select
- linuxKernel.packages.linux_xanmod_latest.isgx
- linuxKernel.packages.linux_xanmod_latest.ivsc-driver
- linuxKernel.packages.linux_xanmod_latest.ixgbevf
- linuxKernel.packages.linux_xanmod_latest.mxu11x0
- linuxKernel.packages.linux_xanmod_latest.ndiswrapper
- linuxKernel.packages.linux_xanmod_latest.nvidiabl
- linuxKernel.packages.linux_xanmod_latest.phc-intel
- linuxKernel.packages.linux_xanmod_latest.r8168
- linuxKernel.packages.linux_xanmod_latest.zfs_2_2
- linuxKernel.packages.linux_xanmod_stable.can-isotp
- linuxKernel.packages.linux_xanmod_stable.dddvb
- linuxKernel.packages.linux_xanmod_stable.intel-speed-select
- linuxKernel.packages.linux_xanmod_stable.isgx
- linuxKernel.packages.linux_xanmod_stable.ivsc-driver
- linuxKernel.packages.linux_xanmod_stable.ixgbevf
- linuxKernel.packages.linux_xanmod_stable.mxu11x0
- linuxKernel.packages.linux_xanmod_stable.ndiswrapper
- linuxKernel.packages.linux_xanmod_stable.nvidiabl
- linuxKernel.packages.linux_xanmod_stable.phc-intel
- linuxKernel.packages.linux_xanmod_stable.r8168
- linuxKernel.packages.linux_xanmod_stable.zfs_2_2
- linuxPackages_xanmod.can-isotp
- linuxPackages_xanmod.dddvb
- linuxPackages_xanmod.intel-speed-select
- linuxPackages_xanmod.isgx
- linuxPackages_xanmod.ivsc-driver
- linuxPackages_xanmod.ixgbevf
- linuxPackages_xanmod.mxu11x0
- linuxPackages_xanmod.ndiswrapper
- linuxPackages_xanmod.nvidiabl
- linuxPackages_xanmod.phc-intel
- linuxPackages_xanmod.r8168
- linuxPackages_xanmod_latest.can-isotp
- linuxPackages_xanmod_latest.dddvb
- linuxPackages_xanmod_latest.intel-speed-select
- linuxPackages_xanmod_latest.isgx
- linuxPackages_xanmod_latest.ivsc-driver
- linuxPackages_xanmod_latest.ixgbevf
- linuxPackages_xanmod_latest.mxu11x0
- linuxPackages_xanmod_latest.ndiswrapper
- linuxPackages_xanmod_latest.nvidiabl
- linuxPackages_xanmod_latest.phc-intel
- linuxPackages_xanmod_latest.r8168
- linuxPackages_xanmod_latest.zfs_2_2
- linuxPackages_xanmod_stable.can-isotp
- linuxPackages_xanmod_stable.dddvb
- linuxPackages_xanmod_stable.intel-speed-select
- linuxPackages_xanmod_stable.isgx
- linuxPackages_xanmod_stable.ivsc-driver
- linuxPackages_xanmod_stable.ixgbevf
- linuxPackages_xanmod_stable.mxu11x0
- linuxPackages_xanmod_stable.ndiswrapper
- linuxPackages_xanmod_stable.nvidiabl
- linuxPackages_xanmod_stable.phc-intel
- linuxPackages_xanmod_stable.r8168
- linuxPackages_xanmod_stable.zfs_2_2

  :x: 269 packages failed to build:

- linux_xanmod (linuxPackages_xanmod.kernel)
- linux_xanmod.dev (linuxPackages_xanmod.kernel.dev)
- linux_xanmod_latest (linuxPackages_xanmod_latest.kernel, linux_xanmod_stable)
- linux_xanmod_latest.dev (linuxPackages_xanmod_latest.kernel.dev, linux_xanmod_stable.dev)
- linuxPackages_xanmod.acpi_call (linuxKernel.packages.linux_xanmod.acpi_call)
- linuxPackages_xanmod.ajantv2 (linuxKernel.packages.linux_xanmod.ajantv2)
- linuxPackages_xanmod.akvcam (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod.amdgpu-i2c (linuxKernel.packages.linux_xanmod.amdgpu-i2c)
- linuxPackages_xanmod.amneziawg (linuxKernel.packages.linux_xanmod.amneziawg)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod.asus-ec-sensors (linuxKernel.packages.linux_xanmod.asus-ec-sensors)
- linuxPackages_xanmod.asus-wmi-sensors (linuxKernel.packages.linux_xanmod.asus-wmi-sensors)
- linuxPackages_xanmod.ax99100 (linuxKernel.packages.linux_xanmod.ax99100)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod.bbswitch (linuxKernel.packages.linux_xanmod.bbswitch)
- linuxPackages_xanmod.broadcom_sta (linuxKernel.packages.linux_xanmod.broadcom_sta)
- linuxPackages_xanmod.ch9344 (linuxKernel.packages.linux_xanmod.ch9344)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod.corefreq (linuxKernel.packages.linux_xanmod.corefreq)
- linuxPackages_xanmod.cryptodev (linuxKernel.packages.linux_xanmod.cryptodev)
- linuxPackages_xanmod.ddcci-driver (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod.decklink (linuxKernel.packages.linux_xanmod.decklink)
- linuxPackages_xanmod.deepin-anything-module (linuxKernel.packages.linux_xanmod.deepin-anything-module)
- linuxPackages_xanmod.digimend (linuxKernel.packages.linux_xanmod.digimend)
- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod.facetimehd (linuxKernel.packages.linux_xanmod.facetimehd)
- linuxPackages_xanmod.fanout (linuxKernel.packages.linux_xanmod.fanout)
- linuxPackages_xanmod.framework-laptop-kmod (linuxKernel.packages.linux_xanmod.framework-laptop-kmod)
- linuxPackages_xanmod.fwts-efi-runtime (linuxKernel.packages.linux_xanmod.fwts-efi-runtime)
- linuxPackages_xanmod.gasket (linuxKernel.packages.linux_xanmod.gasket)
- linuxPackages_xanmod.gcadapter-oc-kmod (linuxKernel.packages.linux_xanmod.gcadapter-oc-kmod)
- linuxPackages_xanmod.hid-ite8291r3 (linuxKernel.packages.linux_xanmod.hid-ite8291r3)
- linuxPackages_xanmod.hid-t150 (linuxKernel.packages.linux_xanmod.hid-t150)
- linuxPackages_xanmod.hid-tmff2 (linuxKernel.packages.linux_xanmod.hid-tmff2)
- linuxPackages_xanmod.hpuefi-mod (linuxKernel.packages.linux_xanmod.hpuefi-mod)
- linuxPackages_xanmod.ipu6-drivers (linuxKernel.packages.linux_xanmod.ipu6-drivers)
- linuxPackages_xanmod.it87 (linuxKernel.packages.linux_xanmod.it87)
- linuxPackages_xanmod.ithc (linuxKernel.packages.linux_xanmod.ithc)
- linuxPackages_xanmod.jool (linuxKernel.packages.linux_xanmod.jool)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod.lenovo-legion-module (linuxKernel.packages.linux_xanmod.lenovo-legion-module)
- linuxPackages_xanmod.linux-gpib (linuxKernel.packages.linux_xanmod.linux-gpib)
- linuxPackages_xanmod.liquidtux (linuxKernel.packages.linux_xanmod.liquidtux)
- linuxPackages_xanmod.lkrg (linuxKernel.packages.linux_xanmod.lkrg)
- linuxPackages_xanmod.lttng-modules (linuxKernel.packages.linux_xanmod.lttng-modules)
- linuxPackages_xanmod.mba6x_bl (linuxKernel.packages.linux_xanmod.mba6x_bl)
- linuxPackages_xanmod.mbp2018-bridge-drv (linuxKernel.packages.linux_xanmod.mbp2018-bridge-drv)
- linuxPackages_xanmod.msi-ec (linuxKernel.packages.linux_xanmod.msi-ec)
- linuxPackages_xanmod.mstflint_access (linuxKernel.packages.linux_xanmod.mstflint_access)
- linuxPackages_xanmod.mwprocapture (linuxKernel.packages.linux_xanmod.mwprocapture)
- linuxPackages_xanmod.nct6687d (linuxKernel.packages.linux_xanmod.nct6687d)
- linuxPackages_xanmod.netatop (linuxKernel.packages.linux_xanmod.netatop)
- linuxPackages_xanmod.new-lg4ff (linuxKernel.packages.linux_xanmod.new-lg4ff)
- linuxPackages_xanmod.nullfs (linuxKernel.packages.linux_xanmod.nullfs)
- linuxPackages_xanmod.nvidia_x11 (linuxKernel.packages.linux_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_latest, linuxPackages_xanmod.nvidia_x11_production)
- linuxPackages_xanmod.nvidia_x11.bin (linuxKernel.packages.linux_xanmod.nvidia_x11.bin, linuxPackages_xanmod.nvidia_x11_latest.bin, linuxPackages_xanmod.nvidia_x11_production.bin)
- linuxPackages_xanmod.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11.firmware, linuxPackages_xanmod.nvidia_x11_latest.firmware, linuxPackages_xanmod.nvidia_x11_production.firmware)
- linuxPackages_xanmod.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11.lib32, linuxPackages_xanmod.nvidia_x11_latest.lib32, linuxPackages_xanmod.nvidia_x11_production.lib32)
- linuxPackages_xanmod.nvidia_x11_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_beta)
- linuxPackages_xanmod.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.bin)
- linuxPackages_xanmod.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_beta.lib32)
- linuxPackages_xanmod.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_beta_open)
- linuxPackages_xanmod.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open, linuxPackages_xanmod.nvidia_x11_production_open, linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535)
- linuxPackages_xanmod.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.bin)
- linuxPackages_xanmod.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.firmware)
- linuxPackages_xanmod.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.lib32)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nxp-pn5xx (linuxKernel.packages.linux_xanmod.nxp-pn5xx)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs, linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod.opensnitch-ebpf (linuxKernel.packages.linux_xanmod.opensnitch-ebpf)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.perf.debug (linuxKernel.packages.linux_xanmod.perf.debug)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod.qc71_laptop (linuxKernel.packages.linux_xanmod.qc71_laptop)
- linuxPackages_xanmod.r8125 (linuxKernel.packages.linux_xanmod.r8125)
- linuxPackages_xanmod.rr-zen_workaround (linuxKernel.packages.linux_xanmod.rr-zen_workaround)
- linuxPackages_xanmod.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack)
- linuxPackages_xanmod.rtl8189es (linuxKernel.packages.linux_xanmod.rtl8189es)
- linuxPackages_xanmod.rtl8189fs (linuxKernel.packages.linux_xanmod.rtl8189fs)
- linuxPackages_xanmod.rtl8192eu (linuxKernel.packages.linux_xanmod.rtl8192eu)
- linuxPackages_xanmod.rtl8723ds (linuxKernel.packages.linux_xanmod.rtl8723ds)
- linuxPackages_xanmod.rtl8812au (linuxKernel.packages.linux_xanmod.rtl8812au)
- linuxPackages_xanmod.rtl8814au (linuxKernel.packages.linux_xanmod.rtl8814au)
- linuxPackages_xanmod.rtl8821au (linuxKernel.packages.linux_xanmod.rtl8821au)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod.rtl8852au (linuxKernel.packages.linux_xanmod.rtl8852au)
- linuxPackages_xanmod.rtl8852bu (linuxKernel.packages.linux_xanmod.rtl8852bu)
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod.rtl88xxau-aircrack (linuxKernel.packages.linux_xanmod.rtl88xxau-aircrack)
- linuxPackages_xanmod.rtw88 (linuxKernel.packages.linux_xanmod.rtw88)
- linuxPackages_xanmod.rust-out-of-tree-module (linuxKernel.packages.linux_xanmod.rust-out-of-tree-module)
- linuxPackages_xanmod.ryzen-smu (linuxKernel.packages.linux_xanmod.ryzen-smu)
- linuxPackages_xanmod.shufflecake (linuxKernel.packages.linux_xanmod.shufflecake)
- linuxPackages_xanmod.shufflecake.bin (linuxKernel.packages.linux_xanmod.shufflecake.bin)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod.system76 (linuxKernel.packages.linux_xanmod.system76)
- linuxPackages_xanmod.system76-acpi (linuxKernel.packages.linux_xanmod.system76-acpi)
- linuxPackages_xanmod.system76-io (linuxKernel.packages.linux_xanmod.system76-io)
- linuxPackages_xanmod.systemtap (linuxKernel.packages.linux_xanmod.systemtap)
- linuxPackages_xanmod.tbs (linuxKernel.packages.linux_xanmod.tbs)
- linuxPackages_xanmod.tmon (linuxKernel.packages.linux_xanmod.tmon)
- linuxPackages_xanmod.tp_smapi (linuxKernel.packages.linux_xanmod.tp_smapi)
- linuxPackages_xanmod.trelay (linuxKernel.packages.linux_xanmod.trelay)
- linuxPackages_xanmod.tsme-test (linuxKernel.packages.linux_xanmod.tsme-test)
- linuxPackages_xanmod.tuxedo-drivers (linuxKernel.packages.linux_xanmod.tuxedo-drivers)
- linuxPackages_xanmod.universal-pidff (linuxKernel.packages.linux_xanmod.universal-pidff)
- linuxPackages_xanmod.v4l2loopback (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.v4l2loopback.bin (linuxKernel.packages.linux_xanmod.v4l2loopback.bin)
- linuxPackages_xanmod.v86d (linuxKernel.packages.linux_xanmod.v86d)
- linuxPackages_xanmod.veikk-linux-driver (linuxKernel.packages.linux_xanmod.veikk-linux-driver)
- linuxPackages_xanmod.vendor-reset (linuxKernel.packages.linux_xanmod.vendor-reset)
- linuxPackages_xanmod.vhba (linuxKernel.packages.linux_xanmod.vhba)
- linuxPackages_xanmod.virtio_vmmci (linuxKernel.packages.linux_xanmod.virtio_vmmci)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod.vmm_clock (linuxKernel.packages.linux_xanmod.vmm_clock)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod.xpad-noone (linuxKernel.packages.linux_xanmod.xpad-noone)
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod.yt6801 (linuxKernel.packages.linux_xanmod.yt6801)
- linuxPackages_xanmod.zenergy (linuxKernel.packages.linux_xanmod.zenergy)
- linuxPackages_xanmod.zenpower (linuxKernel.packages.linux_xanmod.zenpower)
- linuxPackages_xanmod.zfs_2_2 (linuxKernel.packages.linux_xanmod.zfs_2_2)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.acpi_call (linuxKernel.packages.linux_xanmod_latest.acpi_call, linuxPackages_xanmod_stable.acpi_call)
- linuxPackages_xanmod_latest.ajantv2 (linuxKernel.packages.linux_xanmod_latest.ajantv2, linuxPackages_xanmod_stable.ajantv2)
- linuxPackages_xanmod_latest.akvcam (linuxKernel.packages.linux_xanmod_latest.akvcam, linuxPackages_xanmod_stable.akvcam)
- linuxPackages_xanmod_latest.amdgpu-i2c (linuxKernel.packages.linux_xanmod_latest.amdgpu-i2c, linuxPackages_xanmod_stable.amdgpu-i2c)
- linuxPackages_xanmod_latest.amneziawg (linuxKernel.packages.linux_xanmod_latest.amneziawg, linuxPackages_xanmod_stable.amneziawg)
- linuxPackages_xanmod_latest.apfs (linuxKernel.packages.linux_xanmod_latest.apfs, linuxPackages_xanmod_stable.apfs)
- linuxPackages_xanmod_latest.asus-ec-sensors (linuxKernel.packages.linux_xanmod_latest.asus-ec-sensors, linuxPackages_xanmod_stable.asus-ec-sensors)
- linuxPackages_xanmod_latest.asus-wmi-sensors (linuxKernel.packages.linux_xanmod_latest.asus-wmi-sensors, linuxPackages_xanmod_stable.asus-wmi-sensors)
- linuxPackages_xanmod_latest.ax99100 (linuxKernel.packages.linux_xanmod_latest.ax99100, linuxPackages_xanmod_stable.ax99100)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv, linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_xanmod_latest.bbswitch (linuxKernel.packages.linux_xanmod_latest.bbswitch, linuxPackages_xanmod_stable.bbswitch)
- linuxPackages_xanmod_latest.broadcom_sta (linuxKernel.packages.linux_xanmod_latest.broadcom_sta, linuxPackages_xanmod_stable.broadcom_sta)
- linuxPackages_xanmod_latest.ch9344 (linuxKernel.packages.linux_xanmod_latest.ch9344, linuxPackages_xanmod_stable.ch9344)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist, linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_xanmod_latest.corefreq (linuxKernel.packages.linux_xanmod_latest.corefreq, linuxPackages_xanmod_stable.corefreq)
- linuxPackages_xanmod_latest.cryptodev (linuxKernel.packages.linux_xanmod_latest.cryptodev, linuxPackages_xanmod_stable.cryptodev)
- linuxPackages_xanmod_latest.ddcci-driver (linuxKernel.packages.linux_xanmod_latest.ddcci-driver, linuxPackages_xanmod_stable.ddcci-driver)
- linuxPackages_xanmod_latest.decklink (linuxKernel.packages.linux_xanmod_latest.decklink, linuxPackages_xanmod_stable.decklink)
- linuxPackages_xanmod_latest.deepin-anything-module (linuxKernel.packages.linux_xanmod_latest.deepin-anything-module, linuxPackages_xanmod_stable.deepin-anything-module)
- linuxPackages_xanmod_latest.digimend (linuxKernel.packages.linux_xanmod_latest.digimend, linuxPackages_xanmod_stable.digimend)
- linuxPackages_xanmod_latest.dpdk-kmods (linuxKernel.packages.linux_xanmod_latest.dpdk-kmods, linuxPackages_xanmod_stable.dpdk-kmods)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_xanmod_latest.ena (linuxKernel.packages.linux_xanmod_latest.ena, linuxPackages_xanmod_stable.ena)
- linuxPackages_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_latest.evdi, linuxPackages_xanmod_stable.evdi)
- linuxPackages_xanmod_latest.facetimehd (linuxKernel.packages.linux_xanmod_latest.facetimehd, linuxPackages_xanmod_stable.facetimehd)
- linuxPackages_xanmod_latest.fanout (linuxKernel.packages.linux_xanmod_latest.fanout, linuxPackages_xanmod_stable.fanout)
- linuxPackages_xanmod_latest.framework-laptop-kmod (linuxKernel.packages.linux_xanmod_latest.framework-laptop-kmod, linuxPackages_xanmod_stable.framework-laptop-kmod)
- linuxPackages_xanmod_latest.fwts-efi-runtime (linuxKernel.packages.linux_xanmod_latest.fwts-efi-runtime, linuxPackages_xanmod_stable.fwts-efi-runtime)
- linuxPackages_xanmod_latest.gasket (linuxKernel.packages.linux_xanmod_latest.gasket, linuxPackages_xanmod_stable.gasket)
- linuxPackages_xanmod_latest.gcadapter-oc-kmod (linuxKernel.packages.linux_xanmod_latest.gcadapter-oc-kmod, linuxPackages_xanmod_stable.gcadapter-oc-kmod)
- linuxPackages_xanmod_latest.hid-ite8291r3 (linuxKernel.packages.linux_xanmod_latest.hid-ite8291r3, linuxPackages_xanmod_stable.hid-ite8291r3)
- linuxPackages_xanmod_latest.hid-t150 (linuxKernel.packages.linux_xanmod_latest.hid-t150, linuxPackages_xanmod_stable.hid-t150)
- linuxPackages_xanmod_latest.hid-tmff2 (linuxKernel.packages.linux_xanmod_latest.hid-tmff2, linuxPackages_xanmod_stable.hid-tmff2)
- linuxPackages_xanmod_latest.hpuefi-mod (linuxKernel.packages.linux_xanmod_latest.hpuefi-mod, linuxPackages_xanmod_stable.hpuefi-mod)
- linuxPackages_xanmod_latest.ipu6-drivers (linuxKernel.packages.linux_xanmod_latest.ipu6-drivers, linuxPackages_xanmod_stable.ipu6-drivers)
- linuxPackages_xanmod_latest.it87 (linuxKernel.packages.linux_xanmod_latest.it87, linuxPackages_xanmod_stable.it87)
- linuxPackages_xanmod_latest.ithc (linuxKernel.packages.linux_xanmod_latest.ithc, linuxPackages_xanmod_stable.ithc)
- linuxPackages_xanmod_latest.jool (linuxKernel.packages.linux_xanmod_latest.jool, linuxPackages_xanmod_stable.jool)
- linuxPackages_xanmod_latest.kvmfr (linuxKernel.packages.linux_xanmod_latest.kvmfr, linuxPackages_xanmod_stable.kvmfr)
- linuxPackages_xanmod_latest.lenovo-legion-module (linuxKernel.packages.linux_xanmod_latest.lenovo-legion-module, linuxPackages_xanmod_stable.lenovo-legion-module)
- linuxPackages_xanmod_latest.linux-gpib (linuxKernel.packages.linux_xanmod_latest.linux-gpib, linuxPackages_xanmod_stable.linux-gpib)
- linuxPackages_xanmod_latest.liquidtux (linuxKernel.packages.linux_xanmod_latest.liquidtux, linuxPackages_xanmod_stable.liquidtux)
- linuxPackages_xanmod_latest.lkrg (linuxKernel.packages.linux_xanmod_latest.lkrg, linuxPackages_xanmod_stable.lkrg)
- linuxPackages_xanmod_latest.lttng-modules (linuxKernel.packages.linux_xanmod_latest.lttng-modules, linuxPackages_xanmod_stable.lttng-modules)
- linuxPackages_xanmod_latest.mba6x_bl (linuxKernel.packages.linux_xanmod_latest.mba6x_bl, linuxPackages_xanmod_stable.mba6x_bl)
- linuxPackages_xanmod_latest.mbp2018-bridge-drv (linuxKernel.packages.linux_xanmod_latest.mbp2018-bridge-drv, linuxPackages_xanmod_stable.mbp2018-bridge-drv)
- linuxPackages_xanmod_latest.msi-ec (linuxKernel.packages.linux_xanmod_latest.msi-ec, linuxPackages_xanmod_stable.msi-ec)
- linuxPackages_xanmod_latest.mstflint_access (linuxKernel.packages.linux_xanmod_latest.mstflint_access, linuxPackages_xanmod_stable.mstflint_access)
- linuxPackages_xanmod_latest.mwprocapture (linuxKernel.packages.linux_xanmod_latest.mwprocapture, linuxPackages_xanmod_stable.mwprocapture)
- linuxPackages_xanmod_latest.nct6687d (linuxKernel.packages.linux_xanmod_latest.nct6687d, linuxPackages_xanmod_stable.nct6687d)
- linuxPackages_xanmod_latest.netatop (linuxKernel.packages.linux_xanmod_latest.netatop, linuxPackages_xanmod_stable.netatop)
- linuxPackages_xanmod_latest.new-lg4ff (linuxKernel.packages.linux_xanmod_latest.new-lg4ff, linuxPackages_xanmod_stable.new-lg4ff)
- linuxPackages_xanmod_latest.nullfs (linuxKernel.packages.linux_xanmod_latest.nullfs, linuxPackages_xanmod_stable.nullfs)
- linuxPackages_xanmod_latest.nvidia_x11 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11_production)
- linuxPackages_xanmod_latest.nvidia_x11.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.bin, linuxPackages_xanmod_latest.nvidia_x11_latest.bin, linuxPackages_xanmod_latest.nvidia_x11_production.bin, linuxPackages_xanmod_stable.nvidia_x11.bin, linuxPackages_xanmod_stable.nvidia_x11_latest.bin, linuxPackages_xanmod_stable.nvidia_x11_production.bin)
- linuxPackages_xanmod_latest.nvidia_x11.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.firmware, linuxPackages_xanmod_latest.nvidia_x11_latest.firmware, linuxPackages_xanmod_latest.nvidia_x11_production.firmware, linuxPackages_xanmod_stable.nvidia_x11.firmware, linuxPackages_xanmod_stable.nvidia_x11_latest.firmware, linuxPackages_xanmod_stable.nvidia_x11_production.firmware)
- linuxPackages_xanmod_latest.nvidia_x11.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11.lib32, linuxPackages_xanmod_latest.nvidia_x11_latest.lib32, linuxPackages_xanmod_latest.nvidia_x11_production.lib32, linuxPackages_xanmod_stable.nvidia_x11.lib32, linuxPackages_xanmod_stable.nvidia_x11_latest.lib32, linuxPackages_xanmod_stable.nvidia_x11_production.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta, linuxPackages_xanmod_stable.nvidia_x11_beta)
- linuxPackages_xanmod_latest.nvidia_x11_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_beta_open, linuxPackages_xanmod_stable.nvidia_x11_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_latest.nvidia_x11_stable_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535, linuxPackages_xanmod_stable.nvidia_x11_legacy535)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.bin, linuxPackages_xanmod_stable.nvidia_x11_legacy535.bin)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.firmware, linuxPackages_xanmod_stable.nvidia_x11_legacy535.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.lib32, linuxPackages_xanmod_stable.nvidia_x11_legacy535.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nxp-pn5xx (linuxKernel.packages.linux_xanmod_latest.nxp-pn5xx, linuxPackages_xanmod_stable.nxp-pn5xx)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs, linuxPackages_xanmod_latest.openafs_1_8, linuxPackages_xanmod_stable.openafs, linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_xanmod_latest.openrazer (linuxKernel.packages.linux_xanmod_latest.openrazer, linuxPackages_xanmod_stable.openrazer)
- linuxPackages_xanmod_latest.opensnitch-ebpf (linuxKernel.packages.linux_xanmod_latest.opensnitch-ebpf, linuxPackages_xanmod_stable.opensnitch-ebpf)
- linuxPackages_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_latest.perf, linuxPackages_xanmod_stable.perf)
- linuxPackages_xanmod_latest.perf.debug (linuxKernel.packages.linux_xanmod_latest.perf.debug, linuxPackages_xanmod_stable.perf.debug)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools, linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_xanmod_latest.qc71_laptop (linuxKernel.packages.linux_xanmod_latest.qc71_laptop, linuxPackages_xanmod_stable.qc71_laptop)
- linuxPackages_xanmod_latest.r8125 (linuxKernel.packages.linux_xanmod_latest.r8125, linuxPackages_xanmod_stable.r8125)
- linuxPackages_xanmod_latest.rr-zen_workaround (linuxKernel.packages.linux_xanmod_latest.rr-zen_workaround, linuxPackages_xanmod_stable.rr-zen_workaround)
- linuxPackages_xanmod_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod_latest.rtl8188eus-aircrack, linuxPackages_xanmod_stable.rtl8188eus-aircrack)
- linuxPackages_xanmod_latest.rtl8189es (linuxKernel.packages.linux_xanmod_latest.rtl8189es, linuxPackages_xanmod_stable.rtl8189es)
- linuxPackages_xanmod_latest.rtl8189fs (linuxKernel.packages.linux_xanmod_latest.rtl8189fs, linuxPackages_xanmod_stable.rtl8189fs)
- linuxPackages_xanmod_latest.rtl8192eu (linuxKernel.packages.linux_xanmod_latest.rtl8192eu, linuxPackages_xanmod_stable.rtl8192eu)
- linuxPackages_xanmod_latest.rtl8723ds (linuxKernel.packages.linux_xanmod_latest.rtl8723ds, linuxPackages_xanmod_stable.rtl8723ds)
- linuxPackages_xanmod_latest.rtl8812au (linuxKernel.packages.linux_xanmod_latest.rtl8812au, linuxPackages_xanmod_stable.rtl8812au)
- linuxPackages_xanmod_latest.rtl8814au (linuxKernel.packages.linux_xanmod_latest.rtl8814au, linuxPackages_xanmod_stable.rtl8814au)
- linuxPackages_xanmod_latest.rtl8821au (linuxKernel.packages.linux_xanmod_latest.rtl8821au, linuxPackages_xanmod_stable.rtl8821au)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce, linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821cu (linuxKernel.packages.linux_xanmod_latest.rtl8821cu, linuxPackages_xanmod_stable.rtl8821cu)
- linuxPackages_xanmod_latest.rtl8852au (linuxKernel.packages.linux_xanmod_latest.rtl8852au, linuxPackages_xanmod_stable.rtl8852au)
- linuxPackages_xanmod_latest.rtl8852bu (linuxKernel.packages.linux_xanmod_latest.rtl8852bu, linuxPackages_xanmod_stable.rtl8852bu)
- linuxPackages_xanmod_latest.rtl88x2bu (linuxKernel.packages.linux_xanmod_latest.rtl88x2bu, linuxPackages_xanmod_stable.rtl88x2bu)
- linuxPackages_xanmod_latest.rtl88xxau-aircrack (linuxKernel.packages.linux_xanmod_latest.rtl88xxau-aircrack, linuxPackages_xanmod_stable.rtl88xxau-aircrack)
- linuxPackages_xanmod_latest.rtw88 (linuxKernel.packages.linux_xanmod_latest.rtw88, linuxPackages_xanmod_stable.rtw88)
- linuxPackages_xanmod_latest.rust-out-of-tree-module (linuxKernel.packages.linux_xanmod_latest.rust-out-of-tree-module, linuxPackages_xanmod_stable.rust-out-of-tree-module)
- linuxPackages_xanmod_latest.ryzen-smu (linuxKernel.packages.linux_xanmod_latest.ryzen-smu, linuxPackages_xanmod_stable.ryzen-smu)
- linuxPackages_xanmod_latest.shufflecake (linuxKernel.packages.linux_xanmod_latest.shufflecake, linuxPackages_xanmod_stable.shufflecake)
- linuxPackages_xanmod_latest.shufflecake.bin (linuxKernel.packages.linux_xanmod_latest.shufflecake.bin, linuxPackages_xanmod_stable.shufflecake.bin)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig, linuxPackages_xanmod_stable.sysdig)
- linuxPackages_xanmod_latest.system76 (linuxKernel.packages.linux_xanmod_latest.system76, linuxPackages_xanmod_stable.system76)
- linuxPackages_xanmod_latest.system76-acpi (linuxKernel.packages.linux_xanmod_latest.system76-acpi, linuxPackages_xanmod_stable.system76-acpi)
- linuxPackages_xanmod_latest.system76-io (linuxKernel.packages.linux_xanmod_latest.system76-io, linuxPackages_xanmod_stable.system76-io)
- linuxPackages_xanmod_latest.systemtap (linuxKernel.packages.linux_xanmod_latest.systemtap, linuxPackages_xanmod_stable.systemtap)
- linuxPackages_xanmod_latest.tbs (linuxKernel.packages.linux_xanmod_latest.tbs, linuxPackages_xanmod_stable.tbs)
- linuxPackages_xanmod_latest.tmon (linuxKernel.packages.linux_xanmod_latest.tmon, linuxPackages_xanmod_stable.tmon)
- linuxPackages_xanmod_latest.tp_smapi (linuxKernel.packages.linux_xanmod_latest.tp_smapi, linuxPackages_xanmod_stable.tp_smapi)
- linuxPackages_xanmod_latest.trelay (linuxKernel.packages.linux_xanmod_latest.trelay, linuxPackages_xanmod_stable.trelay)
- linuxPackages_xanmod_latest.tsme-test (linuxKernel.packages.linux_xanmod_latest.tsme-test, linuxPackages_xanmod_stable.tsme-test)
- linuxPackages_xanmod_latest.tuxedo-drivers (linuxKernel.packages.linux_xanmod_latest.tuxedo-drivers, linuxPackages_xanmod_stable.tuxedo-drivers)
- linuxPackages_xanmod_latest.universal-pidff (linuxKernel.packages.linux_xanmod_latest.universal-pidff, linuxPackages_xanmod_stable.universal-pidff)
- linuxPackages_xanmod_latest.v4l2loopback (linuxKernel.packages.linux_xanmod_latest.v4l2loopback, linuxPackages_xanmod_stable.v4l2loopback)
- linuxPackages_xanmod_latest.v4l2loopback.bin (linuxKernel.packages.linux_xanmod_latest.v4l2loopback.bin, linuxPackages_xanmod_stable.v4l2loopback.bin)
- linuxPackages_xanmod_latest.v86d (linuxKernel.packages.linux_xanmod_latest.v86d, linuxPackages_xanmod_stable.v86d)
- linuxPackages_xanmod_latest.veikk-linux-driver (linuxKernel.packages.linux_xanmod_latest.veikk-linux-driver, linuxPackages_xanmod_stable.veikk-linux-driver)
- linuxPackages_xanmod_latest.vendor-reset (linuxKernel.packages.linux_xanmod_latest.vendor-reset, linuxPackages_xanmod_stable.vendor-reset)
- linuxPackages_xanmod_latest.vhba (linuxKernel.packages.linux_xanmod_latest.vhba, linuxPackages_xanmod_stable.vhba)
- linuxPackages_xanmod_latest.virtio_vmmci (linuxKernel.packages.linux_xanmod_latest.virtio_vmmci, linuxPackages_xanmod_stable.virtio_vmmci)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.vmm_clock (linuxKernel.packages.linux_xanmod_latest.vmm_clock, linuxPackages_xanmod_stable.vmm_clock)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware, linuxPackages_xanmod_stable.vmware)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone, linuxPackages_xanmod_stable.xone)
- linuxPackages_xanmod_latest.xpad-noone (linuxKernel.packages.linux_xanmod_latest.xpad-noone, linuxPackages_xanmod_stable.xpad-noone)
- linuxPackages_xanmod_latest.xpadneo (linuxKernel.packages.linux_xanmod_latest.xpadneo, linuxPackages_xanmod_stable.xpadneo)
- linuxPackages_xanmod_latest.yt6801 (linuxKernel.packages.linux_xanmod_latest.yt6801, linuxPackages_xanmod_stable.yt6801)
- linuxPackages_xanmod_latest.zenergy (linuxKernel.packages.linux_xanmod_latest.zenergy, linuxPackages_xanmod_stable.zenergy)
- linuxPackages_xanmod_latest.zenpower (linuxKernel.packages.linux_xanmod_latest.zenpower, linuxPackages_xanmod_stable.zenpower)
- linuxPackages_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_2_3, linuxPackages_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_2_3, linuxPackages_xanmod_stable.zfs_unstable)

  :white_check_mark: 18 packages built:

- linuxPackages_xanmod.cpupower (linuxKernel.packages.linux_xanmod.cpupower)
- linuxPackages_xanmod.hyperv-daemons (linuxKernel.packages.linux_xanmod.hyperv-daemons)
- linuxPackages_xanmod.hyperv-daemons.bin (linuxKernel.packages.linux_xanmod.hyperv-daemons.bin)
- linuxPackages_xanmod.hyperv-daemons.lib (linuxKernel.packages.linux_xanmod.hyperv-daemons.lib)
- linuxPackages_xanmod.iio-utils (linuxKernel.packages.linux_xanmod.iio-utils)
- linuxPackages_xanmod.ply (linuxKernel.packages.linux_xanmod.ply)
- linuxPackages_xanmod.turbostat (linuxKernel.packages.linux_xanmod.turbostat)
- linuxPackages_xanmod.usbip (linuxKernel.packages.linux_xanmod.usbip)
- linuxPackages_xanmod.x86_energy_perf_policy (linuxKernel.packages.linux_xanmod.x86_energy_perf_policy)
- linuxPackages_xanmod_latest.cpupower (linuxKernel.packages.linux_xanmod_latest.cpupower, linuxPackages_xanmod_stable.cpupower)
- linuxPackages_xanmod_latest.hyperv-daemons (linuxKernel.packages.linux_xanmod_latest.hyperv-daemons, linuxPackages_xanmod_stable.hyperv-daemons)
- linuxPackages_xanmod_latest.hyperv-daemons.bin (linuxKernel.packages.linux_xanmod_latest.hyperv-daemons.bin, linuxPackages_xanmod_stable.hyperv-daemons.bin)
- linuxPackages_xanmod_latest.hyperv-daemons.lib (linuxKernel.packages.linux_xanmod_latest.hyperv-daemons.lib, linuxPackages_xanmod_stable.hyperv-daemons.lib)
- linuxPackages_xanmod_latest.iio-utils (linuxKernel.packages.linux_xanmod_latest.iio-utils, linuxPackages_xanmod_stable.iio-utils)
- linuxPackages_xanmod_latest.ply (linuxKernel.packages.linux_xanmod_latest.ply, linuxPackages_xanmod_stable.ply)
- linuxPackages_xanmod_latest.turbostat (linuxKernel.packages.linux_xanmod_latest.turbostat, linuxPackages_xanmod_stable.turbostat)
- linuxPackages_xanmod_latest.usbip (linuxKernel.packages.linux_xanmod_latest.usbip, linuxPackages_xanmod_stable.usbip)
- linuxPackages_xanmod_latest.x86_energy_perf_policy (linuxKernel.packages.linux_xanmod_latest.x86_energy_perf_policy, linuxPackages_xanmod_stable.x86_energy_perf_policy)

---

Error logs: `x86_64-linux`

linux_xanmod
<pre>  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ocfs2/ocfs2.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ocfs2/ocfs2_stackglue.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ocfs2/ocfs2_stack_o2cb.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ocfs2/ocfs2_stack_user.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ocfs2/dlmfs/ocfs2_dlmfs.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ocfs2/cluster/ocfs2_nodemanager.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ocfs2/dlm/ocfs2_dlm.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/btrfs/btrfs.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/gfs2/gfs2.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/bcachefs/bcachefs.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/f2fs/f2fs.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/ceph/ceph.ko.xz
  XZ      /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/efivarfs/efivarfs.ko.xz
make[2]: *** [../scripts/Makefile.modinst:159: /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/kernel/kheaders.ko.xz] Error 139
make[2]: *** Deleting file '/nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/kernel/kheaders.ko.xz'
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [../scripts/Makefile.modinst:159: /nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/f2fs/f2fs.ko.xz] Error 139
make[2]: *** Deleting file '/nix/store/9x7r982fmlppiz3h7142rv598v3ij3iq-linux-xanmod-6.12.30/lib/modules/6.12.30-xanmod1/kernel/fs/f2fs/f2fs.ko.xz'
make[1]: *** [/build/source/Makefile:1855: modules_install] Error 2
make: *** [../Makefile:224: __sub-make] Error 2</pre>

linux_xanmod_latest
<pre>  CC [M]  drivers/gpu/drm/nouveau/dispnv50/ovly827e.o
  CC [M]  drivers/gpu/drm/nouveau/dispnv50/ovly907e.o
  CC [M]  drivers/gpu/drm/nouveau/dispnv50/ovly917e.o
  CC [M]  drivers/gpu/drm/nouveau/nouveau_abi16.o
  CC [M]  drivers/gpu/drm/nouveau/nouveau_chan.o
  CC [M]  drivers/gpu/drm/nouveau/nouveau_dma.o
  CC [M]  drivers/gpu/drm/nouveau/nouveau_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nv04_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nv10_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nv17_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nv50_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nv84_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nvc0_fence.o
  CC [M]  drivers/gpu/drm/nouveau/nouveau_led.o
  LD [M]  drivers/gpu/drm/nouveau/nouveau.o
make[4]: *** [../scripts/Makefile.build:465: drivers/gpu/drm] Error 2
make[3]: *** [../scripts/Makefile.build:465: drivers/gpu] Error 2
make[2]: *** [../scripts/Makefile.build:465: drivers] Error 2
make[1]: *** [/build/source/Makefile:1994: .] Error 2
make: *** [/build/source/Makefile:251: __sub-make] Error 2</pre>
