From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] linuxPackages.openafs: Patch for Linux kernel 6.12
Date: Tue, 10 Dec 2024 21:08:44 +0000
Message-ID: <361600.c2532895886@nixpkgs.nixlore.dev>
In-Reply-To: <361600@nixpkgs.nixlore.dev>
References: <361600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361600#issuecomment-2532895886
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 361600`

---
### `x86_64-linux`

  :fast_forward: 32 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19_hardened.openafs
- linuxKernel.packages.linux_4_19_hardened.openafs_1_8
- linuxKernel.packages.linux_5_10_hardened.openafs
- linuxKernel.packages.linux_5_10_hardened.openafs_1_8
- linuxKernel.packages.linux_5_15_hardened.openafs
- linuxKernel.packages.linux_5_15_hardened.openafs_1_8
- linuxKernel.packages.linux_5_4_hardened.openafs
- linuxKernel.packages.linux_5_4_hardened.openafs_1_8
- linuxKernel.packages.linux_6_11_hardened.openafs
- linuxKernel.packages.linux_6_11_hardened.openafs_1_8
- linuxKernel.packages.linux_6_1_hardened.openafs
- linuxKernel.packages.linux_6_1_hardened.openafs_1_8
- linuxKernel.packages.linux_6_6_hardened.openafs
- linuxKernel.packages.linux_6_6_hardened.openafs_1_8
- linuxKernel.packages.linux_hardened.openafs
- linuxKernel.packages.linux_hardened.openafs_1_8
- linuxPackages_4_19_hardened.openafs
- linuxPackages_4_19_hardened.openafs_1_8
- linuxPackages_5_10_hardened.openafs
- linuxPackages_5_10_hardened.openafs_1_8
- linuxPackages_5_15_hardened.openafs
- linuxPackages_5_15_hardened.openafs_1_8
- linuxPackages_5_4_hardened.openafs
- linuxPackages_5_4_hardened.openafs_1_8
- linuxPackages_6_11_hardened.openafs
- linuxPackages_6_11_hardened.openafs_1_8
- linuxPackages_6_1_hardened.openafs
- linuxPackages_6_1_hardened.openafs_1_8
- linuxPackages_6_6_hardened.openafs
- linuxPackages_6_6_hardened.openafs_1_8
- linuxPackages_hardened.openafs
- linuxPackages_hardened.openafs_1_8

  :x: 1 package failed to build:

- linuxPackages_latest-libre.openafs (linuxKernel.packages.linux_latest_libre.openafs ,linuxPackages_latest-libre.openafs_1_8)

  :white_check_mark: 13 packages built:

- linuxKernel.packages.linux_4_19.openafs (linuxKernel.packages.linux_4_19.openafs_1_8)
- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxKernel.packages.linux_6_11.openafs (linuxKernel.packages.linux_6_11.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_12.openafs ,linuxPackages_latest.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_6.openafs ,linuxPackages.openafs_1_8)
- linuxPackages-libre.openafs (linuxKernel.packages.linux_libre.openafs ,linuxPackages-libre.openafs_1_8)
- linuxPackages_lqx.openafs (linuxKernel.packages.linux_lqx.openafs ,linuxPackages_lqx.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs ,linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs ,linuxPackages_xanmod_latest.openafs_1_8 ,linuxPackages_xanmod_stable.openafs ,linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs ,linuxPackages_zen.openafs_1_8)
