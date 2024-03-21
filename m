From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 23.07 -> 23.11
Date: Thu, 21 Mar 2024 18:11:23 +0000
Message-ID: <297787.c2013209639@nixpkgs.nixlore.dev>
In-Reply-To: <297787@nixpkgs.nixlore.dev>
References: <297787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297787#issuecomment-2013209639
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297787` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- redpanda-server

  3 packages failed to build:

- linuxKernel.packages.linux_4_19_hardened.dpdk-kmods
- linuxKernel.packages.linux_5_4_hardened.dpdk-kmods
- linuxKernel.packages.linux_lqx.dpdk-kmods

  23 packages built:

- dpdk
- dpdk.doc
- linuxKernel.packages.linux_4_19.dpdk-kmods
- linuxKernel.packages.linux_4_19.odp-dpdk
- linuxKernel.packages.linux_4_19.pktgen
- linuxKernel.packages.linux_5_10.dpdk-kmods
- linuxKernel.packages.linux_5_10_hardened.dpdk-kmods
- linuxKernel.packages.linux_5_15.dpdk-kmods
- linuxKernel.packages.linux_5_15_hardened.dpdk-kmods
- linuxKernel.packages.linux_5_4.dpdk-kmods
- linuxKernel.packages.linux_6_1.dpdk-kmods
- linuxKernel.packages.linux_6_1_hardened.dpdk-kmods
- linuxKernel.packages.linux_6_6.dpdk-kmods
- linuxKernel.packages.linux_hardened.dpdk-kmods (linuxKernel.packages.linux_6_6_hardened.dpdk-kmods)
- linuxKernel.packages.linux_6_7.dpdk-kmods
- linuxKernel.packages.linux_6_7_hardened.dpdk-kmods
- linuxKernel.packages.linux_6_8.dpdk-kmods
- linuxKernel.packages.linux_latest_libre.dpdk-kmods
- linuxKernel.packages.linux_libre.dpdk-kmods
- linuxKernel.packages.linux_xanmod.dpdk-kmods
- linuxKernel.packages.linux_xanmod_latest.dpdk-kmods (linuxKernel.packages.linux_xanmod_stable.dpdk-kmods)
- linuxKernel.packages.linux_zen.dpdk-kmods
- spdk
