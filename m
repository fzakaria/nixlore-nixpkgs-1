From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Babeltrace updates and Python modules
Date: Sat, 17 Feb 2024 18:24:14 +0000
Message-ID: <285681.c1950276325@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681#issuecomment-1950276325
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 285681` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19.perf.debug
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_19_hardened.perf.debug
- linuxPackages_4_19_hardened.perf
- linuxPackages_4_19_hardened.perf.debug

  18 packages failed to build:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- python312Packages.babeltrace
- python312Packages.babeltrace2
- qemu_full
- qemu_full.debug
- qemu_full.ga
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl)
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  41 packages built:

- babeltrace
- babeltrace2
- cargo-flamegraph
- linuxPackages_5_10_hardened.perf (linuxKernel.packages.linux_5_10.perf)
- linuxPackages_5_10_hardened.perf.debug (linuxKernel.packages.linux_5_10.perf.debug)
- linuxPackages_5_15_hardened.perf (linuxKernel.packages.linux_5_15.perf)
- linuxPackages_5_15_hardened.perf.debug (linuxKernel.packages.linux_5_15.perf.debug)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_5_4_hardened.perf.debug (linuxKernel.packages.linux_5_4_hardened.perf.debug)
- linuxPackages.perf (linuxKernel.packages.linux_6_1.perf)
- linuxPackages.perf.debug (linuxKernel.packages.linux_6_1.perf.debug)
- linuxPackages_hardened.perf (linuxPackages_6_1_hardened.perf)
- linuxPackages_hardened.perf.debug (linuxPackages_6_1_hardened.perf.debug)
- linuxPackages_6_5_hardened.perf (linuxKernel.packages.linux_6_5.perf)
- linuxPackages_6_5_hardened.perf.debug (linuxKernel.packages.linux_6_5.perf.debug)
- linuxKernel.packages.linux_6_6.perf
- linuxKernel.packages.linux_6_6.perf.debug
- linuxPackages_6_6_hardened.perf (linuxKernel.packages.linux_6_6_hardened.perf)
- linuxPackages_6_6_hardened.perf.debug (linuxKernel.packages.linux_6_6_hardened.perf.debug)
- linuxPackages_latest.perf (linuxKernel.packages.linux_6_7.perf)
- linuxPackages_latest.perf.debug (linuxKernel.packages.linux_6_7.perf.debug)
- linuxPackages_6_7_hardened.perf (linuxKernel.packages.linux_6_7_hardened.perf)
- linuxPackages_6_7_hardened.perf.debug (linuxKernel.packages.linux_6_7_hardened.perf.debug)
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
- qtcreator
