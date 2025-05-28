From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] linuxPackages.openafs: Patch for Linux kernel 6.15
Date: Wed, 28 May 2025 15:10:55 +0000
Message-ID: <411615.c2916710687@nixpkgs.nixlore.dev>
In-Reply-To: <411615@nixpkgs.nixlore.dev>
References: <411615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411615#issuecomment-2916710687
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411615`

---
### `x86_64-linux`

  :fast_forward: 32 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10_hardened.openafs
- linuxKernel.packages.linux_5_10_hardened.openafs_1_8
- linuxKernel.packages.linux_5_15_hardened.openafs
- linuxKernel.packages.linux_5_15_hardened.openafs_1_8
- linuxKernel.packages.linux_5_4_hardened.openafs
- linuxKernel.packages.linux_5_4_hardened.openafs_1_8
- linuxKernel.packages.linux_6_12_hardened.openafs
- linuxKernel.packages.linux_6_12_hardened.openafs_1_8
- linuxKernel.packages.linux_6_13_hardened.openafs
- linuxKernel.packages.linux_6_13_hardened.openafs_1_8
- linuxKernel.packages.linux_6_1_hardened.openafs
- linuxKernel.packages.linux_6_1_hardened.openafs_1_8
- linuxKernel.packages.linux_6_6_hardened.openafs
- linuxKernel.packages.linux_6_6_hardened.openafs_1_8
- linuxKernel.packages.linux_hardened.openafs
- linuxKernel.packages.linux_hardened.openafs_1_8
- linuxPackages_5_10_hardened.openafs
- linuxPackages_5_10_hardened.openafs_1_8
- linuxPackages_5_15_hardened.openafs
- linuxPackages_5_15_hardened.openafs_1_8
- linuxPackages_5_4_hardened.openafs
- linuxPackages_5_4_hardened.openafs_1_8
- linuxPackages_6_12_hardened.openafs
- linuxPackages_6_12_hardened.openafs_1_8
- linuxPackages_6_13_hardened.openafs
- linuxPackages_6_13_hardened.openafs_1_8
- linuxPackages_6_1_hardened.openafs
- linuxPackages_6_1_hardened.openafs_1_8
- linuxPackages_6_6_hardened.openafs
- linuxPackages_6_6_hardened.openafs_1_8
- linuxPackages_hardened.openafs
- linuxPackages_hardened.openafs_1_8

  :x: 1 package failed to build:

- linuxPackages_latest-libre.openafs (linuxKernel.packages.linux_latest_libre.openafs, linuxPackages_latest-libre.openafs_1_8)

  :white_check_mark: 13 packages built:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxKernel.packages.linux_6_12.openafs (linuxKernel.packages.linux_6_12.openafs_1_8)
- linuxKernel.packages.linux_6_13.openafs (linuxKernel.packages.linux_6_13.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_14.openafs, linuxPackages_latest.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_6.openafs, linuxPackages.openafs_1_8)
- linuxPackages-libre.openafs (linuxKernel.packages.linux_libre.openafs, linuxPackages-libre.openafs_1_8)
- linuxPackages_lqx.openafs (linuxKernel.packages.linux_lqx.openafs, linuxPackages_lqx.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs, linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs, linuxPackages_xanmod_latest.openafs_1_8, linuxPackages_xanmod_stable.openafs, linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)

---
### `aarch64-linux`

  :fast_forward: 52 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10_hardened.openafs
- linuxKernel.packages.linux_5_10_hardened.openafs_1_8
- linuxKernel.packages.linux_5_15_hardened.openafs
- linuxKernel.packages.linux_5_15_hardened.openafs_1_8
- linuxKernel.packages.linux_5_4_hardened.openafs
- linuxKernel.packages.linux_5_4_hardened.openafs_1_8
- linuxKernel.packages.linux_6_12_hardened.openafs
- linuxKernel.packages.linux_6_12_hardened.openafs_1_8
- linuxKernel.packages.linux_6_13_hardened.openafs
- linuxKernel.packages.linux_6_13_hardened.openafs_1_8
- linuxKernel.packages.linux_6_1_hardened.openafs
- linuxKernel.packages.linux_6_1_hardened.openafs_1_8
- linuxKernel.packages.linux_6_6_hardened.openafs
- linuxKernel.packages.linux_6_6_hardened.openafs_1_8
- linuxKernel.packages.linux_hardened.openafs
- linuxKernel.packages.linux_hardened.openafs_1_8
- linuxKernel.packages.linux_lqx.openafs
- linuxKernel.packages.linux_lqx.openafs_1_8
- linuxKernel.packages.linux_xanmod.openafs
- linuxKernel.packages.linux_xanmod.openafs_1_8
- linuxKernel.packages.linux_xanmod_latest.openafs
- linuxKernel.packages.linux_xanmod_latest.openafs_1_8
- linuxKernel.packages.linux_xanmod_stable.openafs
- linuxKernel.packages.linux_xanmod_stable.openafs_1_8
- linuxKernel.packages.linux_zen.openafs
- linuxKernel.packages.linux_zen.openafs_1_8
- linuxPackages_5_10_hardened.openafs
- linuxPackages_5_10_hardened.openafs_1_8
- linuxPackages_5_15_hardened.openafs
- linuxPackages_5_15_hardened.openafs_1_8
- linuxPackages_5_4_hardened.openafs
- linuxPackages_5_4_hardened.openafs_1_8
- linuxPackages_6_12_hardened.openafs
- linuxPackages_6_12_hardened.openafs_1_8
- linuxPackages_6_13_hardened.openafs
- linuxPackages_6_13_hardened.openafs_1_8
- linuxPackages_6_1_hardened.openafs
- linuxPackages_6_1_hardened.openafs_1_8
- linuxPackages_6_6_hardened.openafs
- linuxPackages_6_6_hardened.openafs_1_8
- linuxPackages_hardened.openafs
- linuxPackages_hardened.openafs_1_8
- linuxPackages_lqx.openafs
- linuxPackages_lqx.openafs_1_8
- linuxPackages_xanmod.openafs
- linuxPackages_xanmod.openafs_1_8
- linuxPackages_xanmod_latest.openafs
- linuxPackages_xanmod_latest.openafs_1_8
- linuxPackages_xanmod_stable.openafs
- linuxPackages_xanmod_stable.openafs_1_8
- linuxPackages_zen.openafs
- linuxPackages_zen.openafs_1_8

  :x: 1 package failed to build:

- linuxPackages_latest-libre.openafs (linuxKernel.packages.linux_latest_libre.openafs, linuxPackages_latest-libre.openafs_1_8)

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxKernel.packages.linux_6_12.openafs (linuxKernel.packages.linux_6_12.openafs_1_8)
- linuxKernel.packages.linux_6_13.openafs (linuxKernel.packages.linux_6_13.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_14.openafs, linuxPackages_latest.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_6.openafs, linuxPackages.openafs_1_8)
- linuxPackages-libre.openafs (linuxKernel.packages.linux_libre.openafs, linuxPackages-libre.openafs_1_8)
