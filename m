From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] zfs_{2_3,unstable}: 2.3.0 -> 2.3.1
Date: Mon, 24 Mar 2025 11:42:15 +0000
Message-ID: <389010.c2747836494@nixpkgs.nixlore.dev>
In-Reply-To: <389010@nixpkgs.nixlore.dev>
References: <389010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389010#issuecomment-2747836494
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 389010`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.zfs_2_3
- linuxKernel.packages.linux_5_4_hardened.zfs_unstable
- linuxPackages_5_4_hardened.zfs_2_3
- linuxPackages_5_4_hardened.zfs_unstable

  :x: 1 package failed to build:

- linuxPackages-libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_2_3, linuxPackages-libre.zfs_unstable)

  :white_check_mark: 21 packages built:

- linuxKernel.packages.linux_5_10.zfs_2_3 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxPackages_5_10_hardened.zfs_2_3 (linuxKernel.packages.linux_5_10_hardened.zfs_2_3, linuxPackages_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxPackages_5_15_hardened.zfs_2_3 (linuxKernel.packages.linux_5_15_hardened.zfs_2_3, linuxPackages_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs_2_3 (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_11.zfs_2_3 (linuxKernel.packages.linux_6_11.zfs_unstable)
- linuxPackages_6_11_hardened.zfs_2_3 (linuxKernel.packages.linux_6_11_hardened.zfs_2_3, linuxPackages_6_11_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages_6_12_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3, linuxPackages_6_12_hardened.zfs_unstable)
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_6_13.zfs_2_3, linuxPackages_latest.zfs_unstable)
- linuxPackages_6_1_hardened.zfs_2_3 (linuxKernel.packages.linux_6_1_hardened.zfs_2_3, linuxPackages_6_1_hardened.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_6.zfs_2_3, linuxPackages.zfs_unstable)
- linuxPackages_hardened.zfs_2_3 (linuxPackages_6_6_hardened.zfs_2_3, linuxPackages_hardened.zfs_unstable)
- linuxPackages_latest-libre.zfs_2_3 (linuxKernel.packages.linux_latest_libre.zfs_2_3, linuxPackages_latest-libre.zfs_unstable)
- linuxPackages_lqx.zfs_2_3 (linuxKernel.packages.linux_lqx.zfs_2_3, linuxPackages_lqx.zfs_unstable)
- linuxPackages_xanmod.zfs_2_3 (linuxKernel.packages.linux_xanmod.zfs_2_3, linuxPackages_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_2_3 (linuxKernel.packages.linux_xanmod_latest.zfs_2_3, linuxPackages_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_2_3, linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_2_3 (linuxKernel.packages.linux_zen.zfs_2_3, linuxPackages_zen.zfs_unstable)
- zfs_2_3 (zfs_unstable)
- zfs_2_3.dev (zfs_unstable.dev)

---
### `aarch64-linux`

  :fast_forward: 24 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.zfs_2_3
- linuxKernel.packages.linux_5_4_hardened.zfs_unstable
- linuxKernel.packages.linux_lqx.zfs_2_3
- linuxKernel.packages.linux_lqx.zfs_unstable
- linuxKernel.packages.linux_xanmod.zfs_2_3
- linuxKernel.packages.linux_xanmod.zfs_unstable
- linuxKernel.packages.linux_xanmod_latest.zfs_2_3
- linuxKernel.packages.linux_xanmod_latest.zfs_unstable
- linuxKernel.packages.linux_xanmod_stable.zfs_2_3
- linuxKernel.packages.linux_xanmod_stable.zfs_unstable
- linuxKernel.packages.linux_zen.zfs_2_3
- linuxKernel.packages.linux_zen.zfs_unstable
- linuxPackages_5_4_hardened.zfs_2_3
- linuxPackages_5_4_hardened.zfs_unstable
- linuxPackages_lqx.zfs_2_3
- linuxPackages_lqx.zfs_unstable
- linuxPackages_xanmod.zfs_2_3
- linuxPackages_xanmod.zfs_unstable
- linuxPackages_xanmod_latest.zfs_2_3
- linuxPackages_xanmod_latest.zfs_unstable
- linuxPackages_xanmod_stable.zfs_2_3
- linuxPackages_xanmod_stable.zfs_unstable
- linuxPackages_zen.zfs_2_3
- linuxPackages_zen.zfs_unstable

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_10.zfs_2_3 (linuxKernel.packages.linux_5_10.zfs_unstable)
- linuxPackages_5_10_hardened.zfs_2_3 (linuxKernel.packages.linux_5_10_hardened.zfs_2_3, linuxPackages_5_10_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_15.zfs_2_3 (linuxKernel.packages.linux_5_15.zfs_unstable)
- linuxPackages_5_15_hardened.zfs_2_3 (linuxKernel.packages.linux_5_15_hardened.zfs_2_3, linuxPackages_5_15_hardened.zfs_unstable)
- linuxKernel.packages.linux_5_4.zfs_2_3 (linuxKernel.packages.linux_5_4.zfs_unstable)
- linuxKernel.packages.linux_6_1.zfs_2_3 (linuxKernel.packages.linux_6_1.zfs_unstable)
- linuxKernel.packages.linux_6_11.zfs_2_3 (linuxKernel.packages.linux_6_11.zfs_unstable)
- linuxPackages_6_11_hardened.zfs_2_3 (linuxKernel.packages.linux_6_11_hardened.zfs_2_3, linuxPackages_6_11_hardened.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_2_3 (linuxKernel.packages.linux_6_12.zfs_unstable)
- linuxPackages_6_12_hardened.zfs_2_3 (linuxKernel.packages.linux_6_12_hardened.zfs_2_3, linuxPackages_6_12_hardened.zfs_unstable)
- linuxPackages_latest.zfs_2_3 (linuxKernel.packages.linux_6_13.zfs_2_3, linuxPackages_latest.zfs_unstable)
- linuxPackages_6_1_hardened.zfs_2_3 (linuxKernel.packages.linux_6_1_hardened.zfs_2_3, linuxPackages_6_1_hardened.zfs_unstable)
- linuxPackages.zfs_2_3 (linuxKernel.packages.linux_6_6.zfs_2_3, linuxPackages.zfs_unstable)
- linuxPackages_hardened.zfs_2_3 (linuxPackages_6_6_hardened.zfs_2_3, linuxPackages_hardened.zfs_unstable)
- linuxPackages_latest-libre.zfs_2_3 (linuxKernel.packages.linux_latest_libre.zfs_2_3, linuxPackages_latest-libre.zfs_unstable)
- linuxPackages-libre.zfs_2_3 (linuxKernel.packages.linux_libre.zfs_2_3, linuxPackages-libre.zfs_unstable)
- zfs_2_3 (zfs_unstable)
- zfs_2_3.dev (zfs_unstable.dev)

---

The failure is, because linux_libre itself failed to build.
