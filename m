From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.2 -> 1.8.3
Date: Sun, 01 Sep 2024 11:31:08 +0000
Message-ID: <329910.c2323299032@nixpkgs.nixlore.dev>
In-Reply-To: <329910@nixpkgs.nixlore.dev>
References: <329910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329910#issuecomment-2323299032
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 329910` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19.perf.debug
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_19_hardened.perf.debug
- linuxKernel.packages.linux_6_8.perf
- linuxKernel.packages.linux_6_8_hardened.perf
- linuxKernel.packages.linux_6_9.perf
- linuxKernel.packages.linux_6_9_hardened.perf
- linuxPackages_4_19_hardened.perf
- linuxPackages_4_19_hardened.perf.debug
- linuxPackages_6_8_hardened.perf
- linuxPackages_6_9_hardened.perf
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

  12 packages failed to build:

- linuxKernel.packages.linux_5_10.perf
- linuxKernel.packages.linux_5_10.perf.debug
- linuxPackages_5_10_hardened.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxPackages_5_10_hardened.perf.debug (linuxKernel.packages.linux_5_10_hardened.perf.debug)
- linuxKernel.packages.linux_5_15.perf
- linuxKernel.packages.linux_5_15.perf.debug
- linuxPackages_5_15_hardened.perf (linuxKernel.packages.linux_5_15_hardened.perf)
- linuxPackages_5_15_hardened.perf.debug (linuxKernel.packages.linux_5_15_hardened.perf.debug)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_5_4_hardened.perf.debug (linuxKernel.packages.linux_5_4_hardened.perf.debug)

  45 packages built:

- cargo-flamegraph
- hotspot
- kernelshark
- libtraceevent
- libtraceevent.dev
- libtraceevent.devman
- libtraceevent.doc
- libtracefs
- libtracefs.dev
- libtracefs.devman
- libtracefs.doc
- linuxKernel.packages.linux_6_1.perf
- linuxKernel.packages.linux_6_1.perf.debug
- linuxPackages_latest.perf (linuxKernel.packages.linux_6_10.perf)
- linuxPackages_latest.perf.debug (linuxKernel.packages.linux_6_10.perf.debug)
- linuxPackages_6_1_hardened.perf (linuxKernel.packages.linux_6_1_hardened.perf)
- linuxPackages_6_1_hardened.perf.debug (linuxKernel.packages.linux_6_1_hardened.perf.debug)
- linuxPackages.perf (linuxKernel.packages.linux_6_6.perf)
- linuxPackages.perf.debug (linuxKernel.packages.linux_6_6.perf.debug)
- linuxPackages_hardened.perf (linuxPackages_6_6_hardened.perf)
- linuxPackages_hardened.perf.debug (linuxPackages_6_6_hardened.perf.debug)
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
- qtcreator
- rasdaemon
- rasdaemon.dev
- rasdaemon.inject
- rasdaemon.man
- trace-cmd
- trace-cmd.dev
- trace-cmd.devman
- trace-cmd.lib
- trace-cmd.man
- uftrace
- uftraceFull
