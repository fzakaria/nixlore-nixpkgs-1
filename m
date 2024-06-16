From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sun, 16 Jun 2024 06:02:12 +0000
Message-ID: <310617.c2171066951@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2171066951
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310617` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19.perf.debug
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_19_hardened.perf.debug
- linuxPackages_4_19_hardened.perf
- linuxPackages_4_19_hardened.perf.debug
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl
- rocmPackages_6.mivisionx
- rocmPackages_6.mivisionx-cpu
- rocmPackages_6.mivisionx-hip

  13 packages failed to build:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- qemu_full
- qemu_full.debug
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  47 packages built:

- babeltrace
- babeltrace2
- cargo-flamegraph
- hotspot
- linuxPackages_5_10_hardened.perf (linuxKernel.packages.linux_5_10.perf)
- linuxPackages_5_10_hardened.perf.debug (linuxKernel.packages.linux_5_10.perf.debug)
- linuxPackages_5_15_hardened.perf (linuxKernel.packages.linux_5_15.perf)
- linuxPackages_5_15_hardened.perf.debug (linuxKernel.packages.linux_5_15.perf.debug)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_5_4_hardened.perf.debug (linuxKernel.packages.linux_5_4_hardened.perf.debug)
- linuxKernel.packages.linux_6_1.perf
- linuxKernel.packages.linux_6_1.perf.debug
- linuxPackages_6_1_hardened.perf (linuxKernel.packages.linux_6_1_hardened.perf)
- linuxPackages_6_1_hardened.perf.debug (linuxKernel.packages.linux_6_1_hardened.perf.debug)
- linuxPackages.perf (linuxKernel.packages.linux_6_6.perf)
- linuxPackages.perf.debug (linuxKernel.packages.linux_6_6.perf.debug)
- linuxPackages_hardened.perf (linuxPackages_6_6_hardened.perf)
- linuxPackages_hardened.perf.debug (linuxPackages_6_6_hardened.perf.debug)
- linuxKernel.packages.linux_6_8.perf
- linuxKernel.packages.linux_6_8.perf.debug
- linuxPackages_6_8_hardened.perf (linuxKernel.packages.linux_6_8_hardened.perf)
- linuxPackages_6_8_hardened.perf.debug (linuxKernel.packages.linux_6_8_hardened.perf.debug)
- linuxPackages_latest.perf (linuxKernel.packages.linux_6_9.perf)
- linuxPackages_latest.perf.debug (linuxKernel.packages.linux_6_9.perf.debug)
- linuxPackages_6_9_hardened.perf (linuxKernel.packages.linux_6_9_hardened.perf)
- linuxPackages_6_9_hardened.perf.debug (linuxKernel.packages.linux_6_9_hardened.perf.debug)
- linuxPackages_latest-libre.perf (linuxKernel.packages.linux_latest_libre.perf)
- linuxPackages_latest-libre.perf.debug (linuxKernel.packages.linux_latest_libre.perf.debug)
- linuxPackages-libre.perf (linuxKernel.packages.linux_libre.perf)
- linuxPackages-libre.perf.debug (linuxKernel.packages.linux_libre.perf.debug)
- linuxPackages_lqx.perf (linuxKernel.packages.linux_lqx.perf)
- linuxPackages_lqx.perf.debug (linuxKernel.packages.linux_lqx.perf.debug)
- linuxPackages_xanmod.perf (linuxKernel.packages.linux_xanmod.perf)
- linuxPackages_xanmod.perf.debug (linuxKernel.packages.linux_xanmod.perf.debug)
- linuxPackages_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_latest.perf ,linuxPackages_xanmod_stable.perf)
- linuxPackages_xanmod_latest.perf.debug (linuxKernel.packages.linux_xanmod_latest.perf.debug ,linuxPackages_xanmod_stable.perf.debug)
- linuxPackages_zen.perf (linuxKernel.packages.linux_zen.perf)
- linuxPackages_zen.perf.debug (linuxKernel.packages.linux_zen.perf.debug)
- lttv
- python311Packages.babeltrace
- python311Packages.babeltrace2
- python312Packages.babeltrace
- python312Packages.babeltrace2
- qtcreator
- rocmPackages.rocgdb (rocmPackages_6.rocgdb)
