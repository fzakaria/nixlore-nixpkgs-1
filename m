From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.7.3 -> 1.8.0
Date: Tue, 26 Dec 2023 11:54:56 +0000
Message-ID: <276790.c1869487981@nixpkgs.nixlore.dev>
In-Reply-To: <276790@nixpkgs.nixlore.dev>
References: <276790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276790#issuecomment-1869487981
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 276790` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19.perf.debug
- linuxKernel.packages.linux_4_19_hardened.perf
- linuxKernel.packages.linux_4_19_hardened.perf.debug
- linuxPackages_4_19_hardened.perf
- linuxPackages_4_19_hardened.perf.debug

  51 packages built:

- cargo-flamegraph
- kernelshark
- libtraceevent
- libtraceevent.dev
- libtraceevent.devman
- libtraceevent.doc
- libtracefs
- libtracefs.dev
- libtracefs.devman
- libtracefs.doc
- linuxPackages_5_10_hardened.perf (linuxKernel.packages.linux_5_10.perf)
- linuxPackages_5_10_hardened.perf.debug (linuxKernel.packages.linux_5_10.perf.debug)
- linuxPackages_5_15_hardened.perf (linuxKernel.packages.linux_5_15.perf)
- linuxPackages_5_15_hardened.perf.debug (linuxKernel.packages.linux_5_15.perf.debug)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug
- linuxPackages_5_4_hardened.perf (linuxKernel.packages.linux_5_4_hardened.perf)
- linuxPackages_5_4_hardened.perf.debug (linuxKernel.packages.linux_5_4_hardened.perf.debug)
- linuxPackages.perf (linuxKernel.packages.linux_6_1.perf ,linuxPackages_6_1_hardened.perf ,linuxPackages_hardened.perf)
- linuxPackages.perf.debug (linuxKernel.packages.linux_6_1.perf.debug ,linuxPackages_6_1_hardened.perf.debug ,linuxPackages_hardened.perf.debug)
- linuxPackages_6_5_hardened.perf (linuxKernel.packages.linux_6_5.perf)
- linuxPackages_6_5_hardened.perf.debug (linuxKernel.packages.linux_6_5.perf.debug)
- linuxPackages_latest.perf (linuxPackages_6_6_hardened.perf)
- linuxPackages_latest.perf.debug (linuxPackages_6_6_hardened.perf.debug)
- linuxPackages_latest-libre.perf (linuxKernel.packages.linux_latest_libre.perf)
- linuxPackages_latest-libre.perf.debug (linuxKernel.packages.linux_latest_libre.perf.debug)
- linuxPackages-libre.perf (linuxKernel.packages.linux_libre.perf)
- linuxPackages-libre.perf.debug (linuxKernel.packages.linux_libre.perf.debug)
- linuxPackages_lqx.perf (linuxKernel.packages.linux_lqx.perf)
- linuxPackages_lqx.perf.debug (linuxKernel.packages.linux_lqx.perf.debug)
- linuxPackages_testing_bcachefs.perf (linuxKernel.packages.linux_testing_bcachefs.perf)
- linuxPackages_testing_bcachefs.perf.debug (linuxKernel.packages.linux_testing_bcachefs.perf.debug)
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
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip ,rocmPackages_5.mivisionx ,rocmPackages_5.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_5.mivisionx-cpu)
- rocmPackages.mivisionx-opencl (rocmPackages_5.mivisionx-opencl)
- trace-cmd
- trace-cmd.dev
- trace-cmd.devman
- trace-cmd.lib
- trace-cmd.man
