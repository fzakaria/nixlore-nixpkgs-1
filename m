From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Sat, 15 Jun 2024 16:35:27 +0000
Message-ID: <310617.c2170244141@nixpkgs.nixlore.dev>
In-Reply-To: <310617@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2170244141
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 310617` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19.perf.debug
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_19_hardened.perf.debug
- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl

  60 packages built:

- babeltrace
- babeltrace2
- cargo-flamegraph
- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- hotspot
- linuxKernel.packages.linux_5_10.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxKernel.packages.linux_5_10.perf.debug (linuxKernel.packages.linux_5_10_hardened.perf.debug)
- linuxKernel.packages.linux_5_15.perf (linuxKernel.packages.linux_5_15_hardened.perf)
- linuxKernel.packages.linux_5_15.perf.debug (linuxKernel.packages.linux_5_15_hardened.perf.debug)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug
- linuxKernel.packages.linux_5_4_hardened.perf
- linuxKernel.packages.linux_5_4_hardened.perf.debug
- linuxKernel.packages.linux_6_1.perf
- linuxKernel.packages.linux_6_1.perf.debug
- linuxKernel.packages.linux_6_1_hardened.perf
- linuxKernel.packages.linux_6_1_hardened.perf.debug
- linuxKernel.packages.linux_6_6.perf
- linuxKernel.packages.linux_6_6.perf.debug
- linuxKernel.packages.linux_hardened.perf (linuxKernel.packages.linux_6_6_hardened.perf)
- linuxKernel.packages.linux_hardened.perf.debug (linuxKernel.packages.linux_6_6_hardened.perf.debug)
- linuxKernel.packages.linux_6_8.perf
- linuxKernel.packages.linux_6_8.perf.debug
- linuxKernel.packages.linux_6_8_hardened.perf
- linuxKernel.packages.linux_6_8_hardened.perf.debug
- linuxKernel.packages.linux_6_9.perf
- linuxKernel.packages.linux_6_9.perf.debug
- linuxKernel.packages.linux_6_9_hardened.perf
- linuxKernel.packages.linux_6_9_hardened.perf.debug
- linuxKernel.packages.linux_latest_libre.perf
- linuxKernel.packages.linux_latest_libre.perf.debug
- linuxKernel.packages.linux_libre.perf
- linuxKernel.packages.linux_libre.perf.debug
- linuxKernel.packages.linux_lqx.perf
- linuxKernel.packages.linux_lqx.perf.debug
- linuxKernel.packages.linux_xanmod.perf
- linuxKernel.packages.linux_xanmod.perf.debug
- linuxKernel.packages.linux_xanmod_latest.perf (linuxKernel.packages.linux_xanmod_stable.perf)
- linuxKernel.packages.linux_xanmod_latest.perf.debug (linuxKernel.packages.linux_xanmod_stable.perf.debug)
- linuxKernel.packages.linux_zen.perf
- linuxKernel.packages.linux_zen.perf.debug
- lttv
- python311Packages.babeltrace
- python311Packages.babeltrace2
- python312Packages.babeltrace
- python312Packages.babeltrace2
- qemu_full
- qemu_full.debug
- qemu_full.ga
- qtcreator
- rocmPackages.rocgdb
- samba4Full
- samba4Full.dev
- samba4Full.man
