From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linuxPackages_latest.perf: add `-O1` workaround for `gcc-13`"
Date: Thu, 04 Jul 2024 18:13:31 +0000
Message-ID: <324366.c2209425749@nixpkgs.nixlore.dev>
In-Reply-To: <324366@nixpkgs.nixlore.dev>
References: <324366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324366#issuecomment-2209425749
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 324366` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.perf
- linuxKernel.packages.linux_4_19.perf.debug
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

  41 packages built:

- cargo-flamegraph
- hotspot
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
- qtcreator
