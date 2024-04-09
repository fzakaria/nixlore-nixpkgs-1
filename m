From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] linuxPackages.v4l2loopback: unstable-2023-11-23 -> 0.12.7-unstable-2024-02-12
Date: Tue, 09 Apr 2024 03:16:02 +0000
Message-ID: <299868.c2044079579@nixpkgs.nixlore.dev>
In-Reply-To: <299868@nixpkgs.nixlore.dev>
References: <299868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299868#issuecomment-2044079579
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299868` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_7.v4l2loopback
- linuxKernel.packages.linux_6_7_hardened.v4l2loopback
- linuxPackages_6_7_hardened.v4l2loopback

  2 packages failed to build:

- linuxPackages_testing_bcachefs.v4l2loopback (linuxKernel.packages.linux_testing_bcachefs.v4l2loopback)
- linuxPackages_testing_bcachefs.v4l2loopback.bin (linuxKernel.packages.linux_testing_bcachefs.v4l2loopback.bin)

  42 packages built:

- linuxKernel.packages.linux_4_19.v4l2loopback
- linuxKernel.packages.linux_4_19.v4l2loopback.bin
- linuxPackages_4_19_hardened.v4l2loopback (linuxKernel.packages.linux_4_19_hardened.v4l2loopback)
- linuxPackages_4_19_hardened.v4l2loopback.bin (linuxKernel.packages.linux_4_19_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_5_10.v4l2loopback
- linuxKernel.packages.linux_5_10.v4l2loopback.bin
- linuxPackages_5_10_hardened.v4l2loopback (linuxKernel.packages.linux_5_10_hardened.v4l2loopback)
- linuxPackages_5_10_hardened.v4l2loopback.bin (linuxKernel.packages.linux_5_10_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_5_15.v4l2loopback
- linuxKernel.packages.linux_5_15.v4l2loopback.bin
- linuxPackages_5_15_hardened.v4l2loopback (linuxKernel.packages.linux_5_15_hardened.v4l2loopback)
- linuxPackages_5_15_hardened.v4l2loopback.bin (linuxKernel.packages.linux_5_15_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_5_4.v4l2loopback
- linuxKernel.packages.linux_5_4.v4l2loopback.bin
- linuxPackages_5_4_hardened.v4l2loopback (linuxKernel.packages.linux_5_4_hardened.v4l2loopback)
- linuxPackages_5_4_hardened.v4l2loopback.bin (linuxKernel.packages.linux_5_4_hardened.v4l2loopback.bin)
- linuxPackages.v4l2loopback (linuxKernel.packages.linux_6_1.v4l2loopback)
- linuxPackages.v4l2loopback.bin (linuxKernel.packages.linux_6_1.v4l2loopback.bin)
- linuxPackages_hardened.v4l2loopback (linuxPackages_6_1_hardened.v4l2loopback)
- linuxPackages_hardened.v4l2loopback.bin (linuxPackages_6_1_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_6_5.v4l2loopback
- linuxKernel.packages.linux_6_5.v4l2loopback.bin
- linuxPackages_6_5_hardened.v4l2loopback (linuxKernel.packages.linux_6_5_hardened.v4l2loopback)
- linuxPackages_6_5_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_5_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_6_6.v4l2loopback
- linuxKernel.packages.linux_6_6.v4l2loopback.bin
- linuxPackages_6_6_hardened.v4l2loopback (linuxKernel.packages.linux_6_6_hardened.v4l2loopback)
- linuxPackages_6_6_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_6_hardened.v4l2loopback.bin)
- linuxPackages_latest.v4l2loopback (linuxKernel.packages.linux_6_8.v4l2loopback)
- linuxPackages_latest.v4l2loopback.bin (linuxKernel.packages.linux_6_8.v4l2loopback.bin)
- linuxPackages_latest-libre.v4l2loopback (linuxKernel.packages.linux_latest_libre.v4l2loopback)
- linuxPackages_latest-libre.v4l2loopback.bin (linuxKernel.packages.linux_latest_libre.v4l2loopback.bin)
- linuxPackages-libre.v4l2loopback (linuxKernel.packages.linux_libre.v4l2loopback)
- linuxPackages-libre.v4l2loopback.bin (linuxKernel.packages.linux_libre.v4l2loopback.bin)
- linuxPackages_lqx.v4l2loopback (linuxKernel.packages.linux_lqx.v4l2loopback)
- linuxPackages_lqx.v4l2loopback.bin (linuxKernel.packages.linux_lqx.v4l2loopback.bin)
- linuxPackages_xanmod.v4l2loopback (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod.v4l2loopback.bin (linuxKernel.packages.linux_xanmod.v4l2loopback.bin)
- linuxPackages_xanmod_latest.v4l2loopback (linuxKernel.packages.linux_xanmod_latest.v4l2loopback ,linuxPackages_xanmod_stable.v4l2loopback)
- linuxPackages_xanmod_latest.v4l2loopback.bin (linuxKernel.packages.linux_xanmod_latest.v4l2loopback.bin ,linuxPackages_xanmod_stable.v4l2loopback.bin)
- linuxPackages_zen.v4l2loopback (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_zen.v4l2loopback.bin (linuxKernel.packages.linux_zen.v4l2loopback.bin)
