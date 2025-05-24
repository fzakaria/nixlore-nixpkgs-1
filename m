From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.veikk-linux-driver: fix build
Date: Sat, 24 May 2025 23:09:41 +0000
Message-ID: <410649.c2907341976@nixpkgs.nixlore.dev>
In-Reply-To: <410649@nixpkgs.nixlore.dev>
References: <410649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410649#issuecomment-2907341976
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410649`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15231706627

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.veikk-linux-driver
- linuxPackages_5_4_hardened.veikk-linux-driver

  :white_check_mark: 22 packages built:

- linuxKernel.packages.linux_5_10.veikk-linux-driver
- linuxPackages_5_10_hardened.veikk-linux-driver (linuxKernel.packages.linux_5_10_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_5_15.veikk-linux-driver
- linuxPackages_5_15_hardened.veikk-linux-driver (linuxKernel.packages.linux_5_15_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_5_4.veikk-linux-driver
- linuxKernel.packages.linux_6_1.veikk-linux-driver
- linuxPackages.veikk-linux-driver (linuxKernel.packages.linux_6_12.veikk-linux-driver)
- linuxPackages_hardened.veikk-linux-driver (linuxPackages_6_12_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_6_13.veikk-linux-driver
- linuxPackages_6_13_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_13_hardened.veikk-linux-driver)
- linuxPackages_latest.veikk-linux-driver (linuxKernel.packages.linux_6_14.veikk-linux-driver)
- linuxPackages_6_14_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_14_hardened.veikk-linux-driver)
- linuxPackages_6_1_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_1_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_6_6.veikk-linux-driver
- linuxPackages_6_6_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_6_hardened.veikk-linux-driver)
- linuxPackages_ham.veikk-linux-driver (linuxKernel.packages.linux_ham.veikk-linux-driver)
- linuxPackages_latest-libre.veikk-linux-driver (linuxKernel.packages.linux_latest_libre.veikk-linux-driver)
- linuxPackages-libre.veikk-linux-driver (linuxKernel.packages.linux_libre.veikk-linux-driver)
- linuxPackages_lqx.veikk-linux-driver (linuxKernel.packages.linux_lqx.veikk-linux-driver)
- linuxPackages_xanmod.veikk-linux-driver (linuxKernel.packages.linux_xanmod.veikk-linux-driver)
- linuxPackages_xanmod_latest.veikk-linux-driver (linuxKernel.packages.linux_xanmod_latest.veikk-linux-driver, linuxPackages_xanmod_stable.veikk-linux-driver)
- linuxPackages_zen.veikk-linux-driver (linuxKernel.packages.linux_zen.veikk-linux-driver)

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.veikk-linux-driver
- linuxKernel.packages.linux_lqx.veikk-linux-driver
- linuxKernel.packages.linux_xanmod.veikk-linux-driver
- linuxKernel.packages.linux_xanmod_latest.veikk-linux-driver
- linuxKernel.packages.linux_xanmod_stable.veikk-linux-driver
- linuxKernel.packages.linux_zen.veikk-linux-driver
- linuxPackages_5_4_hardened.veikk-linux-driver
- linuxPackages_lqx.veikk-linux-driver
- linuxPackages_xanmod.veikk-linux-driver
- linuxPackages_xanmod_latest.veikk-linux-driver
- linuxPackages_xanmod_stable.veikk-linux-driver
- linuxPackages_zen.veikk-linux-driver

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.veikk-linux-driver

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.veikk-linux-driver
- linuxPackages_5_10_hardened.veikk-linux-driver (linuxKernel.packages.linux_5_10_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_5_15.veikk-linux-driver
- linuxPackages_5_15_hardened.veikk-linux-driver (linuxKernel.packages.linux_5_15_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_6_1.veikk-linux-driver
- linuxPackages.veikk-linux-driver (linuxKernel.packages.linux_6_12.veikk-linux-driver)
- linuxPackages_hardened.veikk-linux-driver (linuxPackages_6_12_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_6_13.veikk-linux-driver
- linuxPackages_6_13_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_13_hardened.veikk-linux-driver)
- linuxPackages_latest.veikk-linux-driver (linuxKernel.packages.linux_6_14.veikk-linux-driver)
- linuxPackages_6_14_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_14_hardened.veikk-linux-driver)
- linuxPackages_6_1_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_1_hardened.veikk-linux-driver)
- linuxKernel.packages.linux_6_6.veikk-linux-driver
- linuxPackages_6_6_hardened.veikk-linux-driver (linuxKernel.packages.linux_6_6_hardened.veikk-linux-driver)
- linuxPackages_ham.veikk-linux-driver (linuxKernel.packages.linux_ham.veikk-linux-driver)
- linuxPackages_latest-libre.veikk-linux-driver (linuxKernel.packages.linux_latest_libre.veikk-linux-driver)
- linuxPackages-libre.veikk-linux-driver (linuxKernel.packages.linux_libre.veikk-linux-driver)
