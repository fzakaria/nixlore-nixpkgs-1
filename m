From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shufflecake: init at 0.4.4
Date: Sat, 10 Feb 2024 15:28:51 +0000
Message-ID: <275805.c1937044076@nixpkgs.nixlore.dev>
In-Reply-To: <275805@nixpkgs.nixlore.dev>
References: <275805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275805#issuecomment-1937044076
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275805` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.shufflecake
- linuxKernel.packages.linux_4_19.shufflecake.bin
- linuxKernel.packages.linux_4_19_hardened.shufflecake
- linuxKernel.packages.linux_4_19_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_10.shufflecake
- linuxKernel.packages.linux_5_10.shufflecake.bin
- linuxKernel.packages.linux_5_10_hardened.shufflecake
- linuxKernel.packages.linux_5_10_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_15.shufflecake
- linuxKernel.packages.linux_5_15.shufflecake.bin
- linuxKernel.packages.linux_5_15_hardened.shufflecake
- linuxKernel.packages.linux_5_15_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_4.shufflecake
- linuxKernel.packages.linux_5_4.shufflecake.bin
- linuxKernel.packages.linux_5_4_hardened.shufflecake
- linuxKernel.packages.linux_5_4_hardened.shufflecake.bin
- linuxPackages_4_19_hardened.shufflecake
- linuxPackages_4_19_hardened.shufflecake.bin
- linuxPackages_5_10_hardened.shufflecake
- linuxPackages_5_10_hardened.shufflecake.bin
- linuxPackages_5_15_hardened.shufflecake
- linuxPackages_5_15_hardened.shufflecake.bin
- linuxPackages_5_4_hardened.shufflecake
- linuxPackages_5_4_hardened.shufflecake.bin

  28 packages built:

- linuxPackages.shufflecake (linuxKernel.packages.linux_6_1.shufflecake)
- linuxPackages.shufflecake.bin (linuxKernel.packages.linux_6_1.shufflecake.bin)
- linuxPackages_hardened.shufflecake (linuxPackages_6_1_hardened.shufflecake)
- linuxPackages_hardened.shufflecake.bin (linuxPackages_6_1_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_5.shufflecake
- linuxKernel.packages.linux_6_5.shufflecake.bin
- linuxPackages_6_5_hardened.shufflecake (linuxKernel.packages.linux_6_5_hardened.shufflecake)
- linuxPackages_6_5_hardened.shufflecake.bin (linuxKernel.packages.linux_6_5_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_6.shufflecake
- linuxKernel.packages.linux_6_6.shufflecake.bin
- linuxPackages_6_6_hardened.shufflecake (linuxKernel.packages.linux_6_6_hardened.shufflecake)
- linuxPackages_6_6_hardened.shufflecake.bin (linuxKernel.packages.linux_6_6_hardened.shufflecake.bin)
- linuxPackages_latest.shufflecake (linuxKernel.packages.linux_6_7.shufflecake)
- linuxPackages_latest.shufflecake.bin (linuxKernel.packages.linux_6_7.shufflecake.bin)
- linuxPackages_6_7_hardened.shufflecake (linuxKernel.packages.linux_6_7_hardened.shufflecake)
- linuxPackages_6_7_hardened.shufflecake.bin (linuxKernel.packages.linux_6_7_hardened.shufflecake.bin)
- linuxPackages_latest-libre.shufflecake (linuxKernel.packages.linux_latest_libre.shufflecake)
- linuxPackages_latest-libre.shufflecake.bin (linuxKernel.packages.linux_latest_libre.shufflecake.bin)
- linuxPackages-libre.shufflecake (linuxKernel.packages.linux_libre.shufflecake)
- linuxPackages-libre.shufflecake.bin (linuxKernel.packages.linux_libre.shufflecake.bin)
- linuxPackages_lqx.shufflecake (linuxKernel.packages.linux_lqx.shufflecake)
- linuxPackages_lqx.shufflecake.bin (linuxKernel.packages.linux_lqx.shufflecake.bin)
- linuxPackages_xanmod.shufflecake (linuxKernel.packages.linux_xanmod.shufflecake)
- linuxPackages_xanmod.shufflecake.bin (linuxKernel.packages.linux_xanmod.shufflecake.bin)
- linuxPackages_xanmod_latest.shufflecake (linuxKernel.packages.linux_xanmod_latest.shufflecake ,linuxPackages_xanmod_stable.shufflecake)
- linuxPackages_xanmod_latest.shufflecake.bin (linuxKernel.packages.linux_xanmod_latest.shufflecake.bin ,linuxPackages_xanmod_stable.shufflecake.bin)
- linuxPackages_zen.shufflecake (linuxKernel.packages.linux_zen.shufflecake)
- linuxPackages_zen.shufflecake.bin (linuxKernel.packages.linux_zen.shufflecake.bin)
