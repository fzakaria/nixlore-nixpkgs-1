From: "krzysiek4321" <krzysiek4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf: Fix eBPF skeletons for perf trace 6.11+
Date: Tue, 31 Dec 2024 18:57:18 +0000
Message-ID: <369739.c2566660678@nixpkgs.nixlore.dev>
In-Reply-To: <369739@nixpkgs.nixlore.dev>
References: <369739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369739#issuecomment-2566660678
X-GitHub-Login: krzysiek4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369739`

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

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_4.perf
- linuxKernel.packages.linux_5_4.perf.debug

  :white_check_mark: 35 packages built:

- cargo-flamegraph
- hotspot
- linuxKernel.packages.linux_5_10.perf (linuxKernel.packages.linux_5_10_hardened.perf)
- linuxKernel.packages.linux_5_10.perf.debug (linuxKernel.packages.linux_5_10_hardened.perf.debug)
- linuxKernel.packages.linux_5_15.perf (linuxKernel.packages.linux_5_15_hardened.perf)
- linuxKernel.packages.linux_5_15.perf.debug (linuxKernel.packages.linux_5_15_hardened.perf.debug)
- linuxKernel.packages.linux_5_4_hardened.perf
- linuxKernel.packages.linux_5_4_hardened.perf.debug
- linuxKernel.packages.linux_6_1.perf
- linuxKernel.packages.linux_6_1.perf.debug
- linuxKernel.packages.linux_6_11.perf (linuxKernel.packages.linux_6_11_hardened.perf)
- linuxKernel.packages.linux_6_11.perf.debug (linuxKernel.packages.linux_6_11_hardened.perf.debug)
- linuxKernel.packages.linux_6_12.perf
- linuxKernel.packages.linux_6_12.perf.debug
- linuxKernel.packages.linux_6_12_hardened.perf
- linuxKernel.packages.linux_6_12_hardened.perf.debug
- linuxKernel.packages.linux_6_1_hardened.perf
- linuxKernel.packages.linux_6_1_hardened.perf.debug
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
