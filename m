From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.2.3-unstable-2024-04-09 -> 2.2.3-unstable-2024-04-20 [enables linux 6.8]
Date: Thu, 02 May 2024 14:41:21 +0000
Message-ID: <305682.c2090674948@nixpkgs.nixlore.dev>
In-Reply-To: <305682@nixpkgs.nixlore.dev>
References: <305682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305682#issuecomment-2090674948
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305682` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- linuxKernel.packages.linux_4_19.zfs_unstable
- linuxPackages_4_19_hardened.zfs_unstable (linuxKernel.packages.linux_4_19_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_10.zfs_unstable
- linuxPackages_5_10_hardened.zfs_unstable (linuxKernel.packages.linux_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_unstable
- linuxPackages_5_15_hardened.zfs_unstable (linuxKernel.packages.linux_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs_unstable
- linuxPackages_5_4_hardened.zfs_unstable (linuxKernel.packages.linux_5_4_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_unstable
- linuxPackages_6_1_hardened.zfs_unstable (linuxKernel.packages.linux_6_1_hardened.zfs_unstable)
- linuxPackages.zfs_unstable (linuxKernel.packages.linux_6_6.zfs_unstable)
- linuxPackages_hardened.zfs_unstable (linuxPackages_6_6_hardened.zfs_unstable)
- linuxPackages_latest.zfs_unstable (linuxKernel.packages.linux_6_8.zfs_unstable)
- linuxPackages_latest-libre.zfs_unstable (linuxKernel.packages.linux_latest_libre.zfs_unstable)
- linuxPackages-libre.zfs_unstable (linuxKernel.packages.linux_libre.zfs_unstable)
- linuxPackages_lqx.zfs_unstable (linuxKernel.packages.linux_lqx.zfs_unstable)
- linuxPackages_xanmod.zfs_unstable (linuxKernel.packages.linux_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_unstable (linuxKernel.packages.linux_xanmod_latest.zfs_unstable ,linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_unstable (linuxKernel.packages.linux_zen.zfs_unstable)
- zfs_unstable
- zfs_unstable.dev
