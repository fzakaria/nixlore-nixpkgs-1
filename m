From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ddcci-driver: 0.4.4 -> 0.4.5-unstable-2024-09-26
Date: Thu, 07 Nov 2024 20:46:14 +0000
Message-ID: <354241.r2422122548@nixpkgs.nixlore.dev>
In-Reply-To: <354241@nixpkgs.nixlore.dev>
References: <354241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354241#pullrequestreview-2422122548
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

17 packages built:
linuxKernel.packages.linux_5_10.ddcci-driver linuxPackages_5_10_hardened.ddcci-driver linuxKernel.packages.linux_5_15.ddcci-driver linuxPackages_5_15_hardened.ddcci-driver linuxKernel.packages.linux_5_4.ddcci-driver linuxKernel.packages.linux_6_1.ddcci-driver linuxPackages_latest.ddcci-driver linuxPackages_6_11_hardened.ddcci-driver linuxPackages_6_1_hardened.ddcci-driver linuxPackages.ddcci-driver linuxPackages_hardened.ddcci-driver linuxPackages_latest-libre.ddcci-driver linuxPackages-libre.ddcci-driver linuxPackages_lqx.ddcci-driver linuxPackages_xanmod.ddcci-driver linuxPackages_xanmod_latest.ddcci-driver linuxPackages_zen.ddcci-driver

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354241 --checkout commit`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.ddcci-driver
- linuxPackages_5_4_hardened.ddcci-driver

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.ddcci-driver
- linuxPackages_5_10_hardened.ddcci-driver (linuxKernel.packages.linux_5_10_hardened.ddcci-driver)
- linuxKernel.packages.linux_5_15.ddcci-driver
- linuxPackages_5_15_hardened.ddcci-driver (linuxKernel.packages.linux_5_15_hardened.ddcci-driver)
- linuxKernel.packages.linux_5_4.ddcci-driver
- linuxKernel.packages.linux_6_1.ddcci-driver
- linuxPackages_latest.ddcci-driver (linuxKernel.packages.linux_6_11.ddcci-driver)
- linuxPackages_6_11_hardened.ddcci-driver (linuxKernel.packages.linux_6_11_hardened.ddcci-driver)
- linuxPackages_6_1_hardened.ddcci-driver (linuxKernel.packages.linux_6_1_hardened.ddcci-driver)
- linuxPackages.ddcci-driver (linuxKernel.packages.linux_6_6.ddcci-driver)
- linuxPackages_hardened.ddcci-driver (linuxPackages_6_6_hardened.ddcci-driver)
- linuxPackages_latest-libre.ddcci-driver (linuxKernel.packages.linux_latest_libre.ddcci-driver)
- linuxPackages-libre.ddcci-driver (linuxKernel.packages.linux_libre.ddcci-driver)
- linuxPackages_lqx.ddcci-driver (linuxKernel.packages.linux_lqx.ddcci-driver)
- linuxPackages_xanmod.ddcci-driver (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod_latest.ddcci-driver (linuxKernel.packages.linux_xanmod_latest.ddcci-driver ,linuxPackages_xanmod_stable.ddcci-driver)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)

Reviewed-by: kiike <kiike@users.noreply.github.com>
