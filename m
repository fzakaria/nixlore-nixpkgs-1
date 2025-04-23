From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 4.12.1 -> 4.12.2
Date: Wed, 23 Apr 2025 18:17:52 +0000
Message-ID: <401169.r2788328468@nixpkgs.nixlore.dev>
In-Reply-To: <401169@nixpkgs.nixlore.dev>
References: <401169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401169#pullrequestreview-2788328468
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401169`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4.tuxedo-drivers
- linuxKernel.packages.linux_5_4_hardened.tuxedo-drivers
- linuxPackages_5_4_hardened.tuxedo-drivers

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.tuxedo-drivers
- linuxPackages_5_10_hardened.tuxedo-drivers (linuxKernel.packages.linux_5_10_hardened.tuxedo-drivers)
- linuxPackages_latest-libre.tuxedo-drivers (linuxKernel.packages.linux_latest_libre.tuxedo-drivers)

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_15.tuxedo-drivers
- linuxPackages_5_15_hardened.tuxedo-drivers (linuxKernel.packages.linux_5_15_hardened.tuxedo-drivers)
- linuxKernel.packages.linux_6_1.tuxedo-drivers
- linuxPackages.tuxedo-drivers (linuxKernel.packages.linux_6_12.tuxedo-drivers)
- linuxPackages_hardened.tuxedo-drivers (linuxPackages_6_12_hardened.tuxedo-drivers)
- linuxKernel.packages.linux_6_13.tuxedo-drivers
- linuxPackages_6_13_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_13_hardened.tuxedo-drivers)
- linuxPackages_latest.tuxedo-drivers (linuxKernel.packages.linux_6_14.tuxedo-drivers)
- linuxPackages_6_1_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_1_hardened.tuxedo-drivers)
- linuxKernel.packages.linux_6_6.tuxedo-drivers
- linuxPackages_6_6_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_6_hardened.tuxedo-drivers)
- linuxPackages_ham.tuxedo-drivers (linuxKernel.packages.linux_ham.tuxedo-drivers)
- linuxPackages-libre.tuxedo-drivers (linuxKernel.packages.linux_libre.tuxedo-drivers)
- linuxPackages_lqx.tuxedo-drivers (linuxKernel.packages.linux_lqx.tuxedo-drivers)
- linuxPackages_xanmod.tuxedo-drivers (linuxKernel.packages.linux_xanmod.tuxedo-drivers)
- linuxPackages_xanmod_latest.tuxedo-drivers (linuxKernel.packages.linux_xanmod_latest.tuxedo-drivers, linuxPackages_xanmod_stable.tuxedo-drivers)
- linuxPackages_zen.tuxedo-drivers (linuxKernel.packages.linux_zen.tuxedo-drivers)

---
The failing ones were already failing on hydra

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
