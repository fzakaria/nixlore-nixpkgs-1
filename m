From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtraceevent: 1.8.3 -> 1.8.4
Date: Sun, 13 Oct 2024 21:41:39 +0000
Message-ID: <348347.c2409141395@nixpkgs.nixlore.dev>
In-Reply-To: <348347@nixpkgs.nixlore.dev>
References: <348347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348347#issuecomment-2409141395
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348347`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- rocmPackages.mivisionx
- rocmPackages.mivisionx-cpu
- rocmPackages.mivisionx-hip
- rocmPackages_5.mivisionx
- rocmPackages_5.mivisionx-cpu
- rocmPackages_5.mivisionx-hip
- rocmPackages_5.mivisionx-opencl

  :x: 8 packages failed to build:

- linuxKernel.packages.linux_5_10.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxKernel.packages.linux_5_10.perf.debug (linuxKernel.packages.linux_5_10_hardened.perf.debug)
- linuxKernel.packages.linux_5_15.perf (linuxKernel.packages.linux_5_15_hardened.perf)
- linuxKernel.packages.linux_5_15.perf.debug (linuxKernel.packages.linux_5_15_hardened.perf.debug)
- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug
- linuxKernel.packages.linux_5_4_hardened.perf
- linuxKernel.packages.linux_5_4_hardened.perf.debug

  :white_check_mark: 45 packages built:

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
- linuxKernel.packages.linux_6_1.perf (linuxKernel.packages.linux_6_1_hardened.perf)
- linuxKernel.packages.linux_6_1.perf.debug (linuxKernel.packages.linux_6_1_hardened.perf.debug)
- linuxKernel.packages.linux_6_10.perf
- linuxKernel.packages.linux_6_10.perf.debug
- linuxKernel.packages.linux_6_11.perf
- linuxKernel.packages.linux_6_11.perf.debug
- linuxKernel.packages.linux_6_6.perf
- linuxKernel.packages.linux_6_6.perf.debug
- linuxKernel.packages.linux_hardened.perf (linuxKernel.packages.linux_6_6_hardened.perf)
- linuxKernel.packages.linux_hardened.perf.debug (linuxKernel.packages.linux_6_6_hardened.perf.debug)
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
