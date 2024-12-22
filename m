From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] dpdk: 23.11 -> 23.11.3
Date: Sun, 22 Dec 2024 13:10:31 +0000
Message-ID: <366264.c2558451932@nixpkgs.nixlore.dev>
In-Reply-To: <366264@nixpkgs.nixlore.dev>
References: <366264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366264#issuecomment-2558451932
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366264`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vpp

  :white_check_mark: 7 packages built:

- dpdk (linuxKernel.packages.linux_5_10.dpdk ,linuxKernel.packages.linux_5_10_hardened.dpdk ,linuxKernel.packages.linux_5_15.dpdk ,linuxKernel.packages.linux_5_15_hardened.dpdk ,linuxKernel.packages.linux_5_4.dpdk ,linuxKernel.packages.linux_5_4_hardened.dpdk ,linuxKernel.packages.linux_6_1.dpdk ,linuxKernel.packages.linux_6_11.dpdk ,linuxKernel.packages.linux_6_11_hardened.dpdk ,linuxKernel.packages.linux_6_12.dpdk ,linuxKernel.packages.linux_6_12_hardened.dpdk ,linuxKernel.packages.linux_6_1_hardened.dpdk ,linuxKernel.packages.linux_6_6.dpdk ,linuxKernel.packages.linux_6_6_hardened.dpdk ,linuxKernel.packages.linux_hardened.dpdk ,linuxKernel.packages.linux_latest_libre.dpdk ,linuxKernel.packages.linux_libre.dpdk ,linuxKernel.packages.linux_lqx.dpdk ,linuxKernel.packages.linux_xanmod.dpdk ,linuxKernel.packages.linux_xanmod_latest.dpdk ,linuxKernel.packages.linux_xanmod_stable.dpdk ,linuxKernel.packages.linux_zen.dpdk ,linuxPackages-libre.dpdk ,linuxPackages.dpdk ,linuxPackages_5_10_hardened.dpdk ,linuxPackages_5_15_hardened.dpdk ,linuxPackages_5_4_hardened.dpdk ,linuxPackages_6_11_hardened.dpdk ,linuxPackages_6_12_hardened.dpdk ,linuxPackages_6_1_hardened.dpdk ,linuxPackages_6_6_hardened.dpdk ,linuxPackages_hardened.dpdk ,linuxPackages_latest-libre.dpdk ,linuxPackages_latest.dpdk ,linuxPackages_lqx.dpdk ,linuxPackages_xanmod.dpdk ,linuxPackages_xanmod_latest.dpdk ,linuxPackages_xanmod_stable.dpdk ,linuxPackages_zen.dpdk)
- dpdk.doc (linuxKernel.packages.linux_5_10.dpdk.doc ,linuxKernel.packages.linux_5_10_hardened.dpdk.doc ,linuxKernel.packages.linux_5_15.dpdk.doc ,linuxKernel.packages.linux_5_15_hardened.dpdk.doc ,linuxKernel.packages.linux_5_4.dpdk.doc ,linuxKernel.packages.linux_5_4_hardened.dpdk.doc ,linuxKernel.packages.linux_6_1.dpdk.doc ,linuxKernel.packages.linux_6_11.dpdk.doc ,linuxKernel.packages.linux_6_11_hardened.dpdk.doc ,linuxKernel.packages.linux_6_12.dpdk.doc ,linuxKernel.packages.linux_6_12_hardened.dpdk.doc ,linuxKernel.packages.linux_6_1_hardened.dpdk.doc ,linuxKernel.packages.linux_6_6.dpdk.doc ,linuxKernel.packages.linux_6_6_hardened.dpdk.doc ,linuxKernel.packages.linux_hardened.dpdk.doc ,linuxKernel.packages.linux_latest_libre.dpdk.doc ,linuxKernel.packages.linux_libre.dpdk.doc ,linuxKernel.packages.linux_lqx.dpdk.doc ,linuxKernel.packages.linux_xanmod.dpdk.doc ,linuxKernel.packages.linux_xanmod_latest.dpdk.doc ,linuxKernel.packages.linux_xanmod_stable.dpdk.doc ,linuxKernel.packages.linux_zen.dpdk.doc ,linuxPackages-libre.dpdk.doc ,linuxPackages.dpdk.doc ,linuxPackages_5_10_hardened.dpdk.doc ,linuxPackages_5_15_hardened.dpdk.doc ,linuxPackages_5_4_hardened.dpdk.doc ,linuxPackages_6_11_hardened.dpdk.doc ,linuxPackages_6_12_hardened.dpdk.doc ,linuxPackages_6_1_hardened.dpdk.doc ,linuxPackages_6_6_hardened.dpdk.doc ,linuxPackages_hardened.dpdk.doc ,linuxPackages_latest-libre.dpdk.doc ,linuxPackages_latest.dpdk.doc ,linuxPackages_lqx.dpdk.doc ,linuxPackages_xanmod.dpdk.doc ,linuxPackages_xanmod_latest.dpdk.doc ,linuxPackages_xanmod_stable.dpdk.doc ,linuxPackages_zen.dpdk.doc)
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- openvswitch-dpdk
- openvswitch-dpdk.man
- spdk
