From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 23.07 -> 23.11
Date: Thu, 21 Mar 2024 19:58:28 +0000
Message-ID: <297787.c2013572413@nixpkgs.nixlore.dev>
In-Reply-To: <297787@nixpkgs.nixlore.dev>
References: <297787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297787#issuecomment-2013572413
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297787` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19_hardened.dpdk-kmods
- linuxKernel.packages.linux_5_10_hardened.dpdk-kmods
- linuxKernel.packages.linux_5_15_hardened.dpdk-kmods
- linuxKernel.packages.linux_5_4_hardened.dpdk-kmods
- linuxKernel.packages.linux_6_1_hardened.dpdk-kmods
- linuxKernel.packages.linux_6_6_hardened.dpdk-kmods
- linuxKernel.packages.linux_6_7_hardened.dpdk-kmods
- linuxKernel.packages.linux_hardened.dpdk-kmods
- linuxPackages_4_19_hardened.dpdk-kmods
- linuxPackages_5_10_hardened.dpdk-kmods
- linuxPackages_5_15_hardened.dpdk-kmods
- linuxPackages_5_4_hardened.dpdk-kmods
- linuxPackages_6_1_hardened.dpdk-kmods
- linuxPackages_6_6_hardened.dpdk-kmods
- linuxPackages_6_7_hardened.dpdk-kmods
- linuxPackages_hardened.dpdk-kmods
- redpanda-server

  1 package failed to build:

- linuxPackages_lqx.dpdk-kmods (linuxKernel.packages.linux_lqx.dpdk-kmods)

  18 packages built:

- dpdk (linuxKernel.packages.linux_4_19.dpdk ,linuxKernel.packages.linux_4_19_hardened.dpdk ,linuxKernel.packages.linux_5_10.dpdk ,linuxKernel.packages.linux_5_10_hardened.dpdk ,linuxKernel.packages.linux_5_15.dpdk ,linuxKernel.packages.linux_5_15_hardened.dpdk ,linuxKernel.packages.linux_5_4.dpdk ,linuxKernel.packages.linux_5_4_hardened.dpdk ,linuxKernel.packages.linux_6_1.dpdk ,linuxKernel.packages.linux_6_1_hardened.dpdk ,linuxKernel.packages.linux_6_6.dpdk ,linuxKernel.packages.linux_6_6_hardened.dpdk ,linuxKernel.packages.linux_6_7.dpdk ,linuxKernel.packages.linux_6_7_hardened.dpdk ,linuxKernel.packages.linux_6_8.dpdk ,linuxKernel.packages.linux_hardened.dpdk ,linuxKernel.packages.linux_latest_libre.dpdk ,linuxKernel.packages.linux_libre.dpdk ,linuxKernel.packages.linux_lqx.dpdk ,linuxKernel.packages.linux_xanmod.dpdk ,linuxKernel.packages.linux_xanmod_latest.dpdk ,linuxKernel.packages.linux_xanmod_stable.dpdk ,linuxKernel.packages.linux_zen.dpdk ,linuxPackages-libre.dpdk ,linuxPackages.dpdk ,linuxPackages_4_19_hardened.dpdk ,linuxPackages_5_10_hardened.dpdk ,linuxPackages_5_15_hardened.dpdk ,linuxPackages_5_4_hardened.dpdk ,linuxPackages_6_1_hardened.dpdk ,linuxPackages_6_6_hardened.dpdk ,linuxPackages_6_7_hardened.dpdk ,linuxPackages_hardened.dpdk ,linuxPackages_latest-libre.dpdk ,linuxPackages_latest.dpdk ,linuxPackages_lqx.dpdk ,linuxPackages_xanmod.dpdk ,linuxPackages_xanmod_latest.dpdk ,linuxPackages_xanmod_stable.dpdk ,linuxPackages_zen.dpdk)
- dpdk.doc (linuxKernel.packages.linux_4_19.dpdk.doc ,linuxKernel.packages.linux_4_19_hardened.dpdk.doc ,linuxKernel.packages.linux_5_10.dpdk.doc ,linuxKernel.packages.linux_5_10_hardened.dpdk.doc ,linuxKernel.packages.linux_5_15.dpdk.doc ,linuxKernel.packages.linux_5_15_hardened.dpdk.doc ,linuxKernel.packages.linux_5_4.dpdk.doc ,linuxKernel.packages.linux_5_4_hardened.dpdk.doc ,linuxKernel.packages.linux_6_1.dpdk.doc ,linuxKernel.packages.linux_6_1_hardened.dpdk.doc ,linuxKernel.packages.linux_6_6.dpdk.doc ,linuxKernel.packages.linux_6_6_hardened.dpdk.doc ,linuxKernel.packages.linux_6_7.dpdk.doc ,linuxKernel.packages.linux_6_7_hardened.dpdk.doc ,linuxKernel.packages.linux_6_8.dpdk.doc ,linuxKernel.packages.linux_hardened.dpdk.doc ,linuxKernel.packages.linux_latest_libre.dpdk.doc ,linuxKernel.packages.linux_libre.dpdk.doc ,linuxKernel.packages.linux_lqx.dpdk.doc ,linuxKernel.packages.linux_xanmod.dpdk.doc ,linuxKernel.packages.linux_xanmod_latest.dpdk.doc ,linuxKernel.packages.linux_xanmod_stable.dpdk.doc ,linuxKernel.packages.linux_zen.dpdk.doc ,linuxPackages-libre.dpdk.doc ,linuxPackages.dpdk.doc ,linuxPackages_4_19_hardened.dpdk.doc ,linuxPackages_5_10_hardened.dpdk.doc ,linuxPackages_5_15_hardened.dpdk.doc ,linuxPackages_5_4_hardened.dpdk.doc ,linuxPackages_6_1_hardened.dpdk.doc ,linuxPackages_6_6_hardened.dpdk.doc ,linuxPackages_6_7_hardened.dpdk.doc ,linuxPackages_hardened.dpdk.doc ,linuxPackages_latest-libre.dpdk.doc ,linuxPackages_latest.dpdk.doc ,linuxPackages_lqx.dpdk.doc ,linuxPackages_xanmod.dpdk.doc ,linuxPackages_xanmod_latest.dpdk.doc ,linuxPackages_xanmod_stable.dpdk.doc ,linuxPackages_zen.dpdk.doc)
- linuxKernel.packages.linux_4_19.dpdk-kmods
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- linuxKernel.packages.linux_5_10.dpdk-kmods
- linuxKernel.packages.linux_5_15.dpdk-kmods
- linuxKernel.packages.linux_5_4.dpdk-kmods
- linuxKernel.packages.linux_6_1.dpdk-kmods
- linuxPackages.dpdk-kmods (linuxKernel.packages.linux_6_6.dpdk-kmods)
- linuxKernel.packages.linux_6_7.dpdk-kmods
- linuxPackages_latest.dpdk-kmods (linuxKernel.packages.linux_6_8.dpdk-kmods)
- linuxPackages_latest-libre.dpdk-kmods (linuxKernel.packages.linux_latest_libre.dpdk-kmods)
- linuxPackages-libre.dpdk-kmods (linuxKernel.packages.linux_libre.dpdk-kmods)
- linuxPackages_xanmod.dpdk-kmods (linuxKernel.packages.linux_xanmod.dpdk-kmods)
- linuxPackages_xanmod_latest.dpdk-kmods (linuxKernel.packages.linux_xanmod_latest.dpdk-kmods ,linuxPackages_xanmod_stable.dpdk-kmods)
- linuxPackages_zen.dpdk-kmods (linuxKernel.packages.linux_zen.dpdk-kmods)
- spdk

Log for linuxPackages_lqx.dpdk-kmods (linuxKernel.packages.linux_lqx.dpdk-kmods):
https://gist.githubusercontent.com/Kamillaova/dd0d73fc87cbaffa9cebc593e122518e/raw/8e604a1f76b8a934d6da699ccf71ac0d36d877f5/build.log
