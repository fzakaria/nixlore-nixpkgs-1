From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] linuxPackages.openafs: Patch for Linux kernel 6.15
Date: Sun, 01 Jun 2025 08:33:25 +0000
Message-ID: <411616.c2926816639@nixpkgs.nixlore.dev>
In-Reply-To: <411616@nixpkgs.nixlore.dev>
References: <411616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411616#issuecomment-2926816639
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411616`
Commit: `7baf712d9862e46454abba2ba391d592cac1928e`

---
### `x86_64-linux`

  :fast_forward: 36 packages marked as broken and skipped:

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
- linuxKernel.packages.linux_6_14_hardened.openafs
- linuxKernel.packages.linux_6_14_hardened.openafs_1_8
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
- linuxPackages_6_14_hardened.openafs
- linuxPackages_6_14_hardened.openafs_1_8
- linuxPackages_6_1_hardened.openafs
- linuxPackages_6_1_hardened.openafs_1_8
- linuxPackages_6_6_hardened.openafs
- linuxPackages_6_6_hardened.openafs_1_8
- linuxPackages_hardened.openafs
- linuxPackages_hardened.openafs_1_8

  :white_check_mark: 16 packages built:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_12.openafs, linuxPackages.openafs_1_8)
- linuxKernel.packages.linux_6_13.openafs (linuxKernel.packages.linux_6_13.openafs_1_8)
- linuxKernel.packages.linux_6_14.openafs (linuxKernel.packages.linux_6_14.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_15.openafs, linuxPackages_latest.openafs_1_8)
- linuxKernel.packages.linux_6_6.openafs (linuxKernel.packages.linux_6_6.openafs_1_8)
- linuxPackages_ham.openafs (linuxKernel.packages.linux_ham.openafs, linuxPackages_ham.openafs_1_8)
- linuxPackages_latest-libre.openafs (linuxKernel.packages.linux_latest_libre.openafs, linuxPackages_latest-libre.openafs_1_8)
- linuxPackages-libre.openafs (linuxKernel.packages.linux_libre.openafs, linuxPackages-libre.openafs_1_8)
- linuxPackages_lqx.openafs (linuxKernel.packages.linux_lqx.openafs, linuxPackages_lqx.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs, linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs, linuxPackages_xanmod_latest.openafs_1_8, linuxPackages_xanmod_stable.openafs, linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)

---
### `aarch64-linux`

  :fast_forward: 56 packages marked as broken and skipped:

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
- linuxKernel.packages.linux_6_14_hardened.openafs
- linuxKernel.packages.linux_6_14_hardened.openafs_1_8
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
- linuxPackages_6_14_hardened.openafs
- linuxPackages_6_14_hardened.openafs_1_8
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

- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_12.openafs, linuxPackages.openafs_1_8)
- linuxKernel.packages.linux_6_13.openafs (linuxKernel.packages.linux_6_13.openafs_1_8)
- linuxKernel.packages.linux_6_14.openafs (linuxKernel.packages.linux_6_14.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_15.openafs, linuxPackages_latest.openafs_1_8)
- linuxKernel.packages.linux_6_6.openafs (linuxKernel.packages.linux_6_6.openafs_1_8)
- linuxPackages_ham.openafs (linuxKernel.packages.linux_ham.openafs, linuxPackages_ham.openafs_1_8)
- linuxPackages_latest-libre.openafs (linuxKernel.packages.linux_latest_libre.openafs, linuxPackages_latest-libre.openafs_1_8)
- linuxPackages-libre.openafs (linuxKernel.packages.linux_libre.openafs, linuxPackages-libre.openafs_1_8)
