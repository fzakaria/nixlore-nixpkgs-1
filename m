From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_scx: init at 6.10
Date: Tue, 30 Jul 2024 10:08:50 +0000
Message-ID: <331014.c2257981046@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014#issuecomment-2257981046
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 331014` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  36 packages marked as broken and skipped:

- linuxKernel.packages.linux_scx.can-isotp
- linuxKernel.packages.linux_scx.dddvb
- linuxKernel.packages.linux_scx.drbd
- linuxKernel.packages.linux_scx.intel-speed-select
- linuxKernel.packages.linux_scx.ixgbevf
- linuxKernel.packages.linux_scx.lkrg
- linuxKernel.packages.linux_scx.mxu11x0
- linuxKernel.packages.linux_scx.ndiswrapper
- linuxKernel.packages.linux_scx.nvidiabl
- linuxKernel.packages.linux_scx.phc-intel
- linuxKernel.packages.linux_scx.r8125
- linuxKernel.packages.linux_scx.r8168
- linuxKernel.packages.linux_scx.rtl8188eus-aircrack
- linuxKernel.packages.linux_scx.rust-out-of-tree-module
- linuxKernel.packages.linux_scx.tbs
- linuxKernel.packages.linux_scx.zfs
- linuxKernel.packages.linux_scx.zfs_2_1
- linuxKernel.packages.linux_scx.zfs_2_2
- linuxPackages_scx.can-isotp
- linuxPackages_scx.dddvb
- linuxPackages_scx.drbd
- linuxPackages_scx.intel-speed-select
- linuxPackages_scx.ixgbevf
- linuxPackages_scx.lkrg
- linuxPackages_scx.mxu11x0
- linuxPackages_scx.ndiswrapper
- linuxPackages_scx.nvidiabl
- linuxPackages_scx.phc-intel
- linuxPackages_scx.r8125
- linuxPackages_scx.r8168
- linuxPackages_scx.rtl8188eus-aircrack
- linuxPackages_scx.rust-out-of-tree-module
- linuxPackages_scx.tbs
- linuxPackages_scx.zfs
- linuxPackages_scx.zfs_2_1
- linuxPackages_scx.zfs_2_2

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  31 packages failed to build:

- linuxPackages_scx.ax99100 (linuxKernel.packages.linux_scx.ax99100)
- linuxPackages_scx.ddcci-driver (linuxKernel.packages.linux_scx.ddcci-driver)
- linuxPackages_scx.gasket (linuxKernel.packages.linux_scx.gasket)
- linuxPackages_scx.hyperv-daemons (linuxKernel.packages.linux_scx.hyperv-daemons)
- linuxPackages_scx.hyperv-daemons.bin (linuxKernel.packages.linux_scx.hyperv-daemons.bin)
- linuxPackages_scx.hyperv-daemons.lib (linuxKernel.packages.linux_scx.hyperv-daemons.lib)
- linuxPackages_scx.ipu6-drivers (linuxKernel.packages.linux_scx.ipu6-drivers)
- linuxPackages_scx.isgx (linuxKernel.packages.linux_scx.isgx)
- linuxPackages_scx.ithc (linuxKernel.packages.linux_scx.ithc)
- linuxPackages_scx.ivsc-driver (linuxKernel.packages.linux_scx.ivsc-driver)
- linuxPackages_scx.kvdo (linuxKernel.packages.linux_scx.kvdo)
- linuxPackages_scx.kvmfr (linuxKernel.packages.linux_scx.kvmfr)
- linuxPackages_scx.lttng-modules (linuxKernel.packages.linux_scx.lttng-modules)
- linuxPackages_scx.mba6x_bl (linuxKernel.packages.linux_scx.mba6x_bl)
- linuxPackages_scx.mbp2018-bridge-drv (linuxKernel.packages.linux_scx.mbp2018-bridge-drv)
- linuxPackages_scx.nvidia_x11_legacy535 (linuxKernel.packages.linux_scx.nvidia_x11_legacy535)
- linuxPackages_scx.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_scx.nvidia_x11_legacy535.bin)
- linuxPackages_scx.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_scx.nvidia_x11_legacy535.firmware)
- linuxPackages_scx.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_scx.nvidia_x11_legacy535.lib32)
- linuxPackages_scx.rtl8189es (linuxKernel.packages.linux_scx.rtl8189es)
- linuxPackages_scx.rtl8189fs (linuxKernel.packages.linux_scx.rtl8189fs)
- linuxPackages_scx.rtl8192eu (linuxKernel.packages.linux_scx.rtl8192eu)
- linuxPackages_scx.rtl8821au (linuxKernel.packages.linux_scx.rtl8821au)
- linuxPackages_scx.rtw88 (linuxKernel.packages.linux_scx.rtw88)
- linuxPackages_scx.shufflecake (linuxKernel.packages.linux_scx.shufflecake)
- linuxPackages_scx.shufflecake.bin (linuxKernel.packages.linux_scx.shufflecake.bin)
- linuxPackages_scx.system76-acpi (linuxKernel.packages.linux_scx.system76-acpi)
- linuxPackages_scx.tuxedo-keyboard (linuxKernel.packages.linux_scx.tuxedo-keyboard)
- linuxPackages_scx.vendor-reset (linuxKernel.packages.linux_scx.vendor-reset)
- linuxPackages_scx.vmm_clock (linuxKernel.packages.linux_scx.vmm_clock)
- linuxPackages_scx.vmware (linuxKernel.packages.linux_scx.vmware)

  116 packages built:

- linux_scx (linuxPackages_scx.kernel)
- linux_scx.dev (linuxPackages_scx.kernel.dev)
- linuxPackages_scx.acpi_call (linuxKernel.packages.linux_scx.acpi_call)
- linuxPackages_scx.akvcam (linuxKernel.packages.linux_scx.akvcam)
- linuxPackages_scx.apfs (linuxKernel.packages.linux_scx.apfs)
- linuxPackages_scx.asus-ec-sensors (linuxKernel.packages.linux_scx.asus-ec-sensors)
- linuxPackages_scx.asus-wmi-sensors (linuxKernel.packages.linux_scx.asus-wmi-sensors)
- linuxPackages_scx.batman_adv (linuxKernel.packages.linux_scx.batman_adv)
- linuxPackages_scx.bbswitch (linuxKernel.packages.linux_scx.bbswitch)
- linuxPackages_scx.bcc (linuxKernel.packages.linux_scx.bcc)
- linuxPackages_scx.bcc.man (linuxKernel.packages.linux_scx.bcc.man)
- linuxPackages_scx.bpftrace (linuxKernel.packages.linux_scx.bpftrace)
- linuxPackages_scx.bpftrace.man (linuxKernel.packages.linux_scx.bpftrace.man)
- linuxPackages_scx.broadcom_sta (linuxKernel.packages.linux_scx.broadcom_sta)
- linuxPackages_scx.ch9344 (linuxKernel.packages.linux_scx.ch9344)
- linuxPackages_scx.chipsec (linuxKernel.packages.linux_scx.chipsec)
- linuxPackages_scx.chipsec.dist (linuxKernel.packages.linux_scx.chipsec.dist)
- linuxPackages_scx.cpupower (linuxKernel.packages.linux_scx.cpupower)
- linuxPackages_scx.cryptodev (linuxKernel.packages.linux_scx.cryptodev)
- linuxPackages_scx.decklink (linuxKernel.packages.linux_scx.decklink)
- linuxPackages_scx.deepin-anything-module (linuxKernel.packages.linux_scx.deepin-anything-module)
- linuxPackages_scx.digimend (linuxKernel.packages.linux_scx.digimend)
- linuxPackages_scx.dpdk (linuxKernel.packages.linux_scx.dpdk)
- linuxPackages_scx.dpdk-kmods (linuxKernel.packages.linux_scx.dpdk-kmods)
- linuxPackages_scx.dpdk.doc (linuxKernel.packages.linux_scx.dpdk.doc)
- linuxPackages_scx.ena (linuxKernel.packages.linux_scx.ena)
- linuxPackages_scx.evdi (linuxKernel.packages.linux_scx.evdi)
- linuxPackages_scx.facetimehd (linuxKernel.packages.linux_scx.facetimehd)
- linuxPackages_scx.fanout (linuxKernel.packages.linux_scx.fanout)
- linuxPackages_scx.framework-laptop-kmod (linuxKernel.packages.linux_scx.framework-laptop-kmod)
- linuxPackages_scx.fwts-efi-runtime (linuxKernel.packages.linux_scx.fwts-efi-runtime)
- linuxPackages_scx.gcadapter-oc-kmod (linuxKernel.packages.linux_scx.gcadapter-oc-kmod)
- linuxPackages_scx.hid-ite8291r3 (linuxKernel.packages.linux_scx.hid-ite8291r3)
- linuxPackages_scx.hid-t150 (linuxKernel.packages.linux_scx.hid-t150)
- linuxPackages_scx.hid-tmff2 (linuxKernel.packages.linux_scx.hid-tmff2)
- linuxPackages_scx.hpuefi-mod (linuxKernel.packages.linux_scx.hpuefi-mod)
- linuxPackages_scx.it87 (linuxKernel.packages.linux_scx.it87)
- linuxPackages_scx.jool (linuxKernel.packages.linux_scx.jool)
- linuxPackages_scx.lenovo-legion-module (linuxKernel.packages.linux_scx.lenovo-legion-module)
- linuxPackages_scx.linux-gpib (linuxKernel.packages.linux_scx.linux-gpib)
- linuxPackages_scx.liquidtux (linuxKernel.packages.linux_scx.liquidtux)
- linuxPackages_scx.mm-tools (linuxKernel.packages.linux_scx.mm-tools)
- linuxPackages_scx.mstflint_access (linuxKernel.packages.linux_scx.mstflint_access)
- linuxPackages_scx.mwprocapture (linuxKernel.packages.linux_scx.mwprocapture)
- linuxPackages_scx.nct6687d (linuxKernel.packages.linux_scx.nct6687d)
- linuxPackages_scx.netatop (linuxKernel.packages.linux_scx.netatop)
- linuxPackages_scx.new-lg4ff (linuxKernel.packages.linux_scx.new-lg4ff)
- linuxPackages_scx.nvidia_x11 (linuxKernel.packages.linux_scx.nvidia_x11)
- linuxPackages_scx.nvidia_x11.bin (linuxKernel.packages.linux_scx.nvidia_x11.bin)
- linuxPackages_scx.nvidia_x11.firmware (linuxKernel.packages.linux_scx.nvidia_x11.firmware)
- linuxPackages_scx.nvidia_x11.lib32 (linuxKernel.packages.linux_scx.nvidia_x11.lib32)
- linuxPackages_scx.nvidia_x11_beta (linuxKernel.packages.linux_scx.nvidia_x11_beta)
- linuxPackages_scx.nvidia_x11_beta.bin (linuxKernel.packages.linux_scx.nvidia_x11_beta.bin)
- linuxPackages_scx.nvidia_x11_beta.firmware (linuxKernel.packages.linux_scx.nvidia_x11_beta.firmware)
- linuxPackages_scx.nvidia_x11_beta.lib32 (linuxKernel.packages.linux_scx.nvidia_x11_beta.lib32)
- linuxPackages_scx.nvidia_x11_beta_open (linuxKernel.packages.linux_scx.nvidia_x11_beta_open)
- linuxPackages_scx.nvidia_x11_production (linuxKernel.packages.linux_scx.nvidia_x11_production)
- linuxPackages_scx.nvidia_x11_production.bin (linuxKernel.packages.linux_scx.nvidia_x11_production.bin)
- linuxPackages_scx.nvidia_x11_production.firmware (linuxKernel.packages.linux_scx.nvidia_x11_production.firmware)
- linuxPackages_scx.nvidia_x11_production.lib32 (linuxKernel.packages.linux_scx.nvidia_x11_production.lib32)
- linuxPackages_scx.nvidia_x11_production_open (linuxKernel.packages.linux_scx.nvidia_x11_production_open)
- linuxPackages_scx.nvidia_x11_stable_open (linuxKernel.packages.linux_scx.nvidia_x11_stable_open)
- linuxPackages_scx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_scx.nvidia_x11_vulkan_beta)
- linuxPackages_scx.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_scx.nvidia_x11_vulkan_beta.bin)
- linuxPackages_scx.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_scx.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_scx.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_scx.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_scx.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_scx.nvidia_x11_vulkan_beta_open)
- linuxPackages_scx.oci-seccomp-bpf-hook (linuxKernel.packages.linux_scx.oci-seccomp-bpf-hook)
- linuxPackages_scx.oci-seccomp-bpf-hook.man (linuxKernel.packages.linux_scx.oci-seccomp-bpf-hook.man)
- linuxPackages_scx.odp-dpdk (linuxKernel.packages.linux_scx.odp-dpdk)
- linuxPackages_scx.openafs (linuxKernel.packages.linux_scx.openafs ,linuxPackages_scx.openafs_1_8)
- linuxPackages_scx.openrazer (linuxKernel.packages.linux_scx.openrazer)
- linuxPackages_scx.opensnitch-ebpf (linuxKernel.packages.linux_scx.opensnitch-ebpf)
- linuxPackages_scx.perf (linuxKernel.packages.linux_scx.perf)
- linuxPackages_scx.perf.debug (linuxKernel.packages.linux_scx.perf.debug)
- linuxPackages_scx.pktgen (linuxKernel.packages.linux_scx.pktgen)
- linuxPackages_scx.ply (linuxKernel.packages.linux_scx.ply)
- linuxPackages_scx.prl-tools (linuxKernel.packages.linux_scx.prl-tools)
- linuxPackages_scx.qc71_laptop (linuxKernel.packages.linux_scx.qc71_laptop)
- linuxPackages_scx.rr-zen_workaround (linuxKernel.packages.linux_scx.rr-zen_workaround)
- linuxPackages_scx.rtl8723ds (linuxKernel.packages.linux_scx.rtl8723ds)
- linuxPackages_scx.rtl8812au (linuxKernel.packages.linux_scx.rtl8812au)
- linuxPackages_scx.rtl8814au (linuxKernel.packages.linux_scx.rtl8814au)
- linuxPackages_scx.rtl8821ce (linuxKernel.packages.linux_scx.rtl8821ce)
- linuxPackages_scx.rtl8821cu (linuxKernel.packages.linux_scx.rtl8821cu)
- linuxPackages_scx.rtl8852au (linuxKernel.packages.linux_scx.rtl8852au)
- linuxPackages_scx.rtl8852bu (linuxKernel.packages.linux_scx.rtl8852bu)
- linuxPackages_scx.rtl88x2bu (linuxKernel.packages.linux_scx.rtl88x2bu)
- linuxPackages_scx.rtl88xxau-aircrack (linuxKernel.packages.linux_scx.rtl88xxau-aircrack)
- linuxPackages_scx.ryzen-smu (linuxKernel.packages.linux_scx.ryzen-smu)
- linuxPackages_scx.stdenv (linuxKernel.packages.linux_scx.stdenv)
- linuxPackages_scx.sysdig (linuxKernel.packages.linux_scx.sysdig)
- linuxPackages_scx.system76 (linuxKernel.packages.linux_scx.system76)
- linuxPackages_scx.system76-io (linuxKernel.packages.linux_scx.system76-io)
- linuxPackages_scx.system76-power (linuxKernel.packages.linux_scx.system76-power)
- linuxPackages_scx.system76-scheduler (linuxKernel.packages.linux_scx.system76-scheduler)
- linuxPackages_scx.systemtap (linuxKernel.packages.linux_scx.systemtap)
- linuxPackages_scx.tmon (linuxKernel.packages.linux_scx.tmon)
- linuxPackages_scx.tp_smapi (linuxKernel.packages.linux_scx.tp_smapi)
- linuxPackages_scx.trelay (linuxKernel.packages.linux_scx.trelay)
- linuxPackages_scx.turbostat (linuxKernel.packages.linux_scx.turbostat)
- linuxPackages_scx.usbip (linuxKernel.packages.linux_scx.usbip)
- linuxPackages_scx.v4l2loopback (linuxKernel.packages.linux_scx.v4l2loopback)
- linuxPackages_scx.v4l2loopback.bin (linuxKernel.packages.linux_scx.v4l2loopback.bin)
- linuxPackages_scx.v86d (linuxKernel.packages.linux_scx.v86d)
- linuxPackages_scx.veikk-linux-driver (linuxKernel.packages.linux_scx.veikk-linux-driver)
- linuxPackages_scx.vhba (linuxKernel.packages.linux_scx.vhba)
- linuxPackages_scx.virtio_vmmci (linuxKernel.packages.linux_scx.virtio_vmmci)
- linuxPackages_scx.virtualbox (linuxKernel.packages.linux_scx.virtualbox)
- linuxPackages_scx.virtualboxGuestAdditions (linuxKernel.packages.linux_scx.virtualboxGuestAdditions)
- linuxPackages_scx.x86_energy_perf_policy (linuxKernel.packages.linux_scx.x86_energy_perf_policy)
- linuxPackages_scx.xone (linuxKernel.packages.linux_scx.xone)
- linuxPackages_scx.xpadneo (linuxKernel.packages.linux_scx.xpadneo)
- linuxPackages_scx.zenpower (linuxKernel.packages.linux_scx.zenpower)
- linuxPackages_scx.zfs_unstable (linuxKernel.packages.linux_scx.zfs_unstable)
- nixpkgs-manual
