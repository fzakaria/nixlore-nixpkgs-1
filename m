From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dpdk: 24.07 -> 25.03
Date: Tue, 29 Apr 2025 12:09:56 +0000
Message-ID: <402786.c2838572115@nixpkgs.nixlore.dev>
In-Reply-To: <402786@nixpkgs.nixlore.dev>
References: <402786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402786#issuecomment-2838572115
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mpf. pktgen still broken.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 402786`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pktgen (linuxKernel.packages.linux_5_4.pktgen)

  :white_check_mark: 7 packages built:

- dpdk (linuxKernel.packages.linux_5_10.dpdk, linuxKernel.packages.linux_5_10_hardened.dpdk, linuxKernel.packages.linux_5_15.dpdk, linuxKernel.packages.linux_5_15_hardened.dpdk, linuxKernel.packages.linux_5_4.dpdk, linuxKernel.packages.linux_5_4_hardened.dpdk, linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_12_hardened.dpdk, linuxKernel.packages.linux_6_13.dpdk, linuxKernel.packages.linux_6_13_hardened.dpdk, linuxKernel.packages.linux_6_14.dpdk, linuxKernel.packages.linux_6_1_hardened.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_6_6_hardened.dpdk, linuxKernel.packages.linux_ham.dpdk, linuxKernel.packages.linux_hardened.dpdk, linuxKernel.packages.linux_latest_libre.dpdk, linuxKernel.packages.linux_libre.dpdk, linuxKernel.packages.linux_lqx.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk)
- dpdk.doc (linuxKernel.packages.linux_5_10.dpdk.doc, linuxKernel.packages.linux_5_10_hardened.dpdk.doc, linuxKernel.packages.linux_5_15.dpdk.doc, linuxKernel.packages.linux_5_15_hardened.dpdk.doc, linuxKernel.packages.linux_5_4.dpdk.doc, linuxKernel.packages.linux_5_4_hardened.dpdk.doc, linuxKernel.packages.linux_6_1.dpdk.doc, linuxKernel.packages.linux_6_12.dpdk.doc, linuxKernel.packages.linux_6_12_hardened.dpdk.doc, linuxKernel.packages.linux_6_13.dpdk.doc, linuxKernel.packages.linux_6_13_hardened.dpdk.doc, linuxKernel.packages.linux_6_14.dpdk.doc, linuxKernel.packages.linux_6_1_hardened.dpdk.doc, linuxKernel.packages.linux_6_6.dpdk.doc, linuxKernel.packages.linux_6_6_hardened.dpdk.doc, linuxKernel.packages.linux_ham.dpdk.doc, linuxKernel.packages.linux_hardened.dpdk.doc, linuxKernel.packages.linux_latest_libre.dpdk.doc, linuxKernel.packages.linux_libre.dpdk.doc, linuxKernel.packages.linux_lqx.dpdk.doc, linuxKernel.packages.linux_xanmod.dpdk.doc, linuxKernel.packages.linux_xanmod_latest.dpdk.doc, linuxKernel.packages.linux_xanmod_stable.dpdk.doc, linuxKernel.packages.linux_zen.dpdk.doc)
- odp-dpdk (linuxKernel.packages.linux_5_4.odp-dpdk)
- openvswitch-dpdk
- openvswitch-dpdk.man
- spdk
- vpp
