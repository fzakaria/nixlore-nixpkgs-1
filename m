From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8821cu: unstable-2024-09-27 -> unstable-2025-05-08
Date: Sun, 25 May 2025 00:32:27 +0000
Message-ID: <410667.c2907525445@nixpkgs.nixlore.dev>
In-Reply-To: <410667@nixpkgs.nixlore.dev>
References: <410667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410667#issuecomment-2907525445
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410667`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15232148699

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8821cu
- linuxPackages_5_4_hardened.rtl8821cu

  :white_check_mark: 22 packages built:

- linuxKernel.packages.linux_5_10.rtl8821cu
- linuxPackages_5_10_hardened.rtl8821cu (linuxKernel.packages.linux_5_10_hardened.rtl8821cu)
- linuxKernel.packages.linux_5_15.rtl8821cu
- linuxPackages_5_15_hardened.rtl8821cu (linuxKernel.packages.linux_5_15_hardened.rtl8821cu)
- linuxKernel.packages.linux_5_4.rtl8821cu
- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_12.rtl8821cu)
- linuxPackages_hardened.rtl8821cu (linuxPackages_6_12_hardened.rtl8821cu)
- linuxKernel.packages.linux_6_13.rtl8821cu
- linuxPackages_6_13_hardened.rtl8821cu (linuxKernel.packages.linux_6_13_hardened.rtl8821cu)
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_6_14.rtl8821cu)
- linuxPackages_6_14_hardened.rtl8821cu (linuxKernel.packages.linux_6_14_hardened.rtl8821cu)
- linuxPackages_6_1_hardened.rtl8821cu (linuxKernel.packages.linux_6_1_hardened.rtl8821cu)
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxPackages_6_6_hardened.rtl8821cu (linuxKernel.packages.linux_6_6_hardened.rtl8821cu)
- linuxPackages_ham.rtl8821cu (linuxKernel.packages.linux_ham.rtl8821cu)
- linuxPackages_latest-libre.rtl8821cu (linuxKernel.packages.linux_latest_libre.rtl8821cu)
- linuxPackages-libre.rtl8821cu (linuxKernel.packages.linux_libre.rtl8821cu)
- linuxPackages_lqx.rtl8821cu (linuxKernel.packages.linux_lqx.rtl8821cu)
- linuxPackages_xanmod.rtl8821cu (linuxKernel.packages.linux_xanmod.rtl8821cu)
- linuxPackages_xanmod_latest.rtl8821cu (linuxKernel.packages.linux_xanmod_latest.rtl8821cu, linuxPackages_xanmod_stable.rtl8821cu)
- linuxPackages_zen.rtl8821cu (linuxKernel.packages.linux_zen.rtl8821cu)

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8821cu
- linuxKernel.packages.linux_lqx.rtl8821cu
- linuxKernel.packages.linux_xanmod.rtl8821cu
- linuxKernel.packages.linux_xanmod_latest.rtl8821cu
- linuxKernel.packages.linux_xanmod_stable.rtl8821cu
- linuxKernel.packages.linux_zen.rtl8821cu
- linuxPackages_5_4_hardened.rtl8821cu
- linuxPackages_lqx.rtl8821cu
- linuxPackages_xanmod.rtl8821cu
- linuxPackages_xanmod_latest.rtl8821cu
- linuxPackages_xanmod_stable.rtl8821cu
- linuxPackages_zen.rtl8821cu

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.rtl8821cu

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.rtl8821cu
- linuxPackages_5_10_hardened.rtl8821cu (linuxKernel.packages.linux_5_10_hardened.rtl8821cu)
- linuxKernel.packages.linux_5_15.rtl8821cu
- linuxPackages_5_15_hardened.rtl8821cu (linuxKernel.packages.linux_5_15_hardened.rtl8821cu)
- linuxKernel.packages.linux_6_1.rtl8821cu
- linuxPackages.rtl8821cu (linuxKernel.packages.linux_6_12.rtl8821cu)
- linuxPackages_hardened.rtl8821cu (linuxPackages_6_12_hardened.rtl8821cu)
- linuxKernel.packages.linux_6_13.rtl8821cu
- linuxPackages_6_13_hardened.rtl8821cu (linuxKernel.packages.linux_6_13_hardened.rtl8821cu)
- linuxPackages_latest.rtl8821cu (linuxKernel.packages.linux_6_14.rtl8821cu)
- linuxPackages_6_14_hardened.rtl8821cu (linuxKernel.packages.linux_6_14_hardened.rtl8821cu)
- linuxPackages_6_1_hardened.rtl8821cu (linuxKernel.packages.linux_6_1_hardened.rtl8821cu)
- linuxKernel.packages.linux_6_6.rtl8821cu
- linuxPackages_6_6_hardened.rtl8821cu (linuxKernel.packages.linux_6_6_hardened.rtl8821cu)
- linuxPackages_ham.rtl8821cu (linuxKernel.packages.linux_ham.rtl8821cu)
- linuxPackages_latest-libre.rtl8821cu (linuxKernel.packages.linux_latest_libre.rtl8821cu)
- linuxPackages-libre.rtl8821cu (linuxKernel.packages.linux_libre.rtl8821cu)
