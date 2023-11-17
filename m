From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] linuxPackages.apfs: 0.3.4 -> 0.3.5
Date: Fri, 17 Nov 2023 17:14:29 +0000
Message-ID: <267910.c1816798452@nixpkgs.nixlore.dev>
In-Reply-To: <267910@nixpkgs.nixlore.dev>
References: <267910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267910#issuecomment-1816798452
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267910` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.apfs
- linuxPackages_hardkernel_latest.apfs

  1 package failed to build:

- linuxPackages_testing_bcachefs.apfs (linuxKernel.packages.linux_testing_bcachefs.apfs)

  21 packages built:

- linuxKernel.packages.linux_4_14.apfs
- linuxPackages_4_14_hardened.apfs (linuxKernel.packages.linux_4_14_hardened.apfs)
- linuxKernel.packages.linux_4_19.apfs
- linuxPackages_4_19_hardened.apfs (linuxKernel.packages.linux_4_19_hardened.apfs)
- linuxKernel.packages.linux_5_10.apfs
- linuxPackages_5_10_hardened.apfs (linuxKernel.packages.linux_5_10_hardened.apfs)
- linuxKernel.packages.linux_5_15.apfs
- linuxPackages_5_15_hardened.apfs (linuxKernel.packages.linux_5_15_hardened.apfs)
- linuxKernel.packages.linux_5_4.apfs
- linuxPackages_5_4_hardened.apfs (linuxKernel.packages.linux_5_4_hardened.apfs)
- linuxPackages.apfs (linuxKernel.packages.linux_6_1.apfs)
- linuxPackages_hardened.apfs (linuxPackages_6_1_hardened.apfs)
- linuxKernel.packages.linux_6_5.apfs
- linuxPackages_6_5_hardened.apfs (linuxKernel.packages.linux_6_5_hardened.apfs)
- linuxPackages_latest.apfs (linuxKernel.packages.linux_6_6.apfs)
- linuxPackages_latest-libre.apfs (linuxKernel.packages.linux_latest_libre.apfs)
- linuxPackages-libre.apfs (linuxKernel.packages.linux_libre.apfs)
- linuxPackages_lqx.apfs (linuxKernel.packages.linux_lqx.apfs)
- linuxPackages_xanmod.apfs (linuxKernel.packages.linux_xanmod.apfs)
- linuxPackages_xanmod_latest.apfs (linuxKernel.packages.linux_xanmod_latest.apfs ,linuxPackages_xanmod_stable.apfs)
- linuxPackages_zen.apfs (linuxKernel.packages.linux_zen.apfs)
