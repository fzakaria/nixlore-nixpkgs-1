From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpdk: apply patch for CVE-2024-11614
Date: Fri, 20 Dec 2024 10:19:27 +0000
Message-ID: <366259.c2556700038@nixpkgs.nixlore.dev>
In-Reply-To: <366259@nixpkgs.nixlore.dev>
References: <366259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366259#issuecomment-2556700038
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 366259`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- openvswitch-dpdk
- openvswitch-dpdk.man
- spdk
- vpp

  :white_check_mark: 2 packages built:

- dpdk (linuxKernel.packages.linux_5_10.dpdk ,linuxKernel.packages.linux_5_10_hardened.dpdk ,linuxKernel.packages.linux_5_15.dpdk ,linuxKernel.packages.linux_5_15_hardened.dpdk ,linuxKernel.packages.linux_5_4.dpdk ,linuxKernel.packages.linux_5_4_hardened.dpdk ,linuxKernel.packages.linux_6_1.dpdk ,linuxKernel.packages.linux_6_11.dpdk ,linuxKernel.packages.linux_6_11_hardened.dpdk ,linuxKernel.packages.linux_6_12.dpdk ,linuxKernel.packages.linux_6_12_hardened.dpdk ,linuxKernel.packages.linux_6_1_hardened.dpdk ,linuxKernel.packages.linux_6_6.dpdk ,linuxKernel.packages.linux_6_6_hardened.dpdk ,linuxKernel.packages.linux_hardened.dpdk ,linuxKernel.packages.linux_latest_libre.dpdk ,linuxKernel.packages.linux_libre.dpdk ,linuxKernel.packages.linux_lqx.dpdk ,linuxKernel.packages.linux_xanmod.dpdk ,linuxKernel.packages.linux_xanmod_latest.dpdk ,linuxKernel.packages.linux_xanmod_stable.dpdk ,linuxKernel.packages.linux_zen.dpdk ,linuxPackages-libre.dpdk ,linuxPackages.dpdk ,linuxPackages_5_10_hardened.dpdk ,linuxPackages_5_15_hardened.dpdk ,linuxPackages_5_4_hardened.dpdk ,linuxPackages_6_11_hardened.dpdk ,linuxPackages_6_12_hardened.dpdk ,linuxPackages_6_1_hardened.dpdk ,linuxPackages_6_6_hardened.dpdk ,linuxPackages_hardened.dpdk ,linuxPackages_latest-libre.dpdk ,linuxPackages_latest.dpdk ,linuxPackages_lqx.dpdk ,linuxPackages_xanmod.dpdk ,linuxPackages_xanmod_latest.dpdk ,linuxPackages_xanmod_stable.dpdk ,linuxPackages_zen.dpdk)
- dpdk.doc (linuxKernel.packages.linux_5_10.dpdk.doc ,linuxKernel.packages.linux_5_10_hardened.dpdk.doc ,linuxKernel.packages.linux_5_15.dpdk.doc ,linuxKernel.packages.linux_5_15_hardened.dpdk.doc ,linuxKernel.packages.linux_5_4.dpdk.doc ,linuxKernel.packages.linux_5_4_hardened.dpdk.doc ,linuxKernel.packages.linux_6_1.dpdk.doc ,linuxKernel.packages.linux_6_11.dpdk.doc ,linuxKernel.packages.linux_6_11_hardened.dpdk.doc ,linuxKernel.packages.linux_6_12.dpdk.doc ,linuxKernel.packages.linux_6_12_hardened.dpdk.doc ,linuxKernel.packages.linux_6_1_hardened.dpdk.doc ,linuxKernel.packages.linux_6_6.dpdk.doc ,linuxKernel.packages.linux_6_6_hardened.dpdk.doc ,linuxKernel.packages.linux_hardened.dpdk.doc ,linuxKernel.packages.linux_latest_libre.dpdk.doc ,linuxKernel.packages.linux_libre.dpdk.doc ,linuxKernel.packages.linux_lqx.dpdk.doc ,linuxKernel.packages.linux_xanmod.dpdk.doc ,linuxKernel.packages.linux_xanmod_latest.dpdk.doc ,linuxKernel.packages.linux_xanmod_stable.dpdk.doc ,linuxKernel.packages.linux_zen.dpdk.doc ,linuxPackages-libre.dpdk.doc ,linuxPackages.dpdk.doc ,linuxPackages_5_10_hardened.dpdk.doc ,linuxPackages_5_15_hardened.dpdk.doc ,linuxPackages_5_4_hardened.dpdk.doc ,linuxPackages_6_11_hardened.dpdk.doc ,linuxPackages_6_12_hardened.dpdk.doc ,linuxPackages_6_1_hardened.dpdk.doc ,linuxPackages_6_6_hardened.dpdk.doc ,linuxPackages_hardened.dpdk.doc ,linuxPackages_latest-libre.dpdk.doc ,linuxPackages_latest.dpdk.doc ,linuxPackages_lqx.dpdk.doc ,linuxPackages_xanmod.dpdk.doc ,linuxPackages_xanmod_latest.dpdk.doc ,linuxPackages_xanmod_stable.dpdk.doc ,linuxPackages_zen.dpdk.doc)
