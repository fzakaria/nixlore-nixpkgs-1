From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.shufflecake: 0.5.1 -> 0.5.2; fix build with gcc 14
Date: Sat, 24 May 2025 22:49:35 +0000
Message-ID: <410642.c2907279008@nixpkgs.nixlore.dev>
In-Reply-To: <410642@nixpkgs.nixlore.dev>
References: <410642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410642#issuecomment-2907279008
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 410642`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15231609436

---
### `x86_64-linux`

  :fast_forward: 18 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.shufflecake
- linuxKernel.packages.linux_5_10.shufflecake.bin
- linuxKernel.packages.linux_5_10_hardened.shufflecake
- linuxKernel.packages.linux_5_10_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_15.shufflecake
- linuxKernel.packages.linux_5_15.shufflecake.bin
- linuxKernel.packages.linux_5_15_hardened.shufflecake
- linuxKernel.packages.linux_5_15_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_4.shufflecake
- linuxKernel.packages.linux_5_4.shufflecake.bin
- linuxKernel.packages.linux_5_4_hardened.shufflecake
- linuxKernel.packages.linux_5_4_hardened.shufflecake.bin
- linuxPackages_5_10_hardened.shufflecake
- linuxPackages_5_10_hardened.shufflecake.bin
- linuxPackages_5_15_hardened.shufflecake
- linuxPackages_5_15_hardened.shufflecake.bin
- linuxPackages_5_4_hardened.shufflecake
- linuxPackages_5_4_hardened.shufflecake.bin

  :white_check_mark: 34 packages built:

- linuxKernel.packages.linux_6_1.shufflecake
- linuxKernel.packages.linux_6_1.shufflecake.bin
- linuxPackages.shufflecake (linuxKernel.packages.linux_6_12.shufflecake)
- linuxPackages.shufflecake.bin (linuxKernel.packages.linux_6_12.shufflecake.bin)
- linuxPackages_hardened.shufflecake (linuxPackages_6_12_hardened.shufflecake)
- linuxPackages_hardened.shufflecake.bin (linuxPackages_6_12_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_13.shufflecake
- linuxKernel.packages.linux_6_13.shufflecake.bin
- linuxPackages_6_13_hardened.shufflecake (linuxKernel.packages.linux_6_13_hardened.shufflecake)
- linuxPackages_6_13_hardened.shufflecake.bin (linuxKernel.packages.linux_6_13_hardened.shufflecake.bin)
- linuxPackages_latest.shufflecake (linuxKernel.packages.linux_6_14.shufflecake)
- linuxPackages_latest.shufflecake.bin (linuxKernel.packages.linux_6_14.shufflecake.bin)
- linuxPackages_6_14_hardened.shufflecake (linuxKernel.packages.linux_6_14_hardened.shufflecake)
- linuxPackages_6_14_hardened.shufflecake.bin (linuxKernel.packages.linux_6_14_hardened.shufflecake.bin)
- linuxPackages_6_1_hardened.shufflecake (linuxKernel.packages.linux_6_1_hardened.shufflecake)
- linuxPackages_6_1_hardened.shufflecake.bin (linuxKernel.packages.linux_6_1_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_6.shufflecake
- linuxKernel.packages.linux_6_6.shufflecake.bin
- linuxPackages_6_6_hardened.shufflecake (linuxKernel.packages.linux_6_6_hardened.shufflecake)
- linuxPackages_6_6_hardened.shufflecake.bin (linuxKernel.packages.linux_6_6_hardened.shufflecake.bin)
- linuxPackages_ham.shufflecake (linuxKernel.packages.linux_ham.shufflecake)
- linuxPackages_ham.shufflecake.bin (linuxKernel.packages.linux_ham.shufflecake.bin)
- linuxPackages_latest-libre.shufflecake (linuxKernel.packages.linux_latest_libre.shufflecake)
- linuxPackages_latest-libre.shufflecake.bin (linuxKernel.packages.linux_latest_libre.shufflecake.bin)
- linuxPackages-libre.shufflecake (linuxKernel.packages.linux_libre.shufflecake)
- linuxPackages-libre.shufflecake.bin (linuxKernel.packages.linux_libre.shufflecake.bin)
- linuxPackages_lqx.shufflecake (linuxKernel.packages.linux_lqx.shufflecake)
- linuxPackages_lqx.shufflecake.bin (linuxKernel.packages.linux_lqx.shufflecake.bin)
- linuxPackages_xanmod.shufflecake (linuxKernel.packages.linux_xanmod.shufflecake)
- linuxPackages_xanmod.shufflecake.bin (linuxKernel.packages.linux_xanmod.shufflecake.bin)
- linuxPackages_xanmod_latest.shufflecake (linuxKernel.packages.linux_xanmod_latest.shufflecake, linuxPackages_xanmod_stable.shufflecake)
- linuxPackages_xanmod_latest.shufflecake.bin (linuxKernel.packages.linux_xanmod_latest.shufflecake.bin, linuxPackages_xanmod_stable.shufflecake.bin)
- linuxPackages_zen.shufflecake (linuxKernel.packages.linux_zen.shufflecake)
- linuxPackages_zen.shufflecake.bin (linuxKernel.packages.linux_zen.shufflecake.bin)

---
### `aarch64-linux`

  :fast_forward: 38 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.shufflecake
- linuxKernel.packages.linux_5_10.shufflecake.bin
- linuxKernel.packages.linux_5_10_hardened.shufflecake
- linuxKernel.packages.linux_5_10_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_15.shufflecake
- linuxKernel.packages.linux_5_15.shufflecake.bin
- linuxKernel.packages.linux_5_15_hardened.shufflecake
- linuxKernel.packages.linux_5_15_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_4.shufflecake
- linuxKernel.packages.linux_5_4.shufflecake.bin
- linuxKernel.packages.linux_5_4_hardened.shufflecake
- linuxKernel.packages.linux_5_4_hardened.shufflecake.bin
- linuxKernel.packages.linux_lqx.shufflecake
- linuxKernel.packages.linux_lqx.shufflecake.bin
- linuxKernel.packages.linux_xanmod.shufflecake
- linuxKernel.packages.linux_xanmod.shufflecake.bin
- linuxKernel.packages.linux_xanmod_latest.shufflecake
- linuxKernel.packages.linux_xanmod_latest.shufflecake.bin
- linuxKernel.packages.linux_xanmod_stable.shufflecake
- linuxKernel.packages.linux_xanmod_stable.shufflecake.bin
- linuxKernel.packages.linux_zen.shufflecake
- linuxKernel.packages.linux_zen.shufflecake.bin
- linuxPackages_5_10_hardened.shufflecake
- linuxPackages_5_10_hardened.shufflecake.bin
- linuxPackages_5_15_hardened.shufflecake
- linuxPackages_5_15_hardened.shufflecake.bin
- linuxPackages_5_4_hardened.shufflecake
- linuxPackages_5_4_hardened.shufflecake.bin
- linuxPackages_lqx.shufflecake
- linuxPackages_lqx.shufflecake.bin
- linuxPackages_xanmod.shufflecake
- linuxPackages_xanmod.shufflecake.bin
- linuxPackages_xanmod_latest.shufflecake
- linuxPackages_xanmod_latest.shufflecake.bin
- linuxPackages_xanmod_stable.shufflecake
- linuxPackages_xanmod_stable.shufflecake.bin
- linuxPackages_zen.shufflecake
- linuxPackages_zen.shufflecake.bin

  :white_check_mark: 26 packages built:

- linuxKernel.packages.linux_6_1.shufflecake
- linuxKernel.packages.linux_6_1.shufflecake.bin
- linuxPackages.shufflecake (linuxKernel.packages.linux_6_12.shufflecake)
- linuxPackages.shufflecake.bin (linuxKernel.packages.linux_6_12.shufflecake.bin)
- linuxPackages_hardened.shufflecake (linuxPackages_6_12_hardened.shufflecake)
- linuxPackages_hardened.shufflecake.bin (linuxPackages_6_12_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_13.shufflecake
- linuxKernel.packages.linux_6_13.shufflecake.bin
- linuxPackages_6_13_hardened.shufflecake (linuxKernel.packages.linux_6_13_hardened.shufflecake)
- linuxPackages_6_13_hardened.shufflecake.bin (linuxKernel.packages.linux_6_13_hardened.shufflecake.bin)
- linuxPackages_latest.shufflecake (linuxKernel.packages.linux_6_14.shufflecake)
- linuxPackages_latest.shufflecake.bin (linuxKernel.packages.linux_6_14.shufflecake.bin)
- linuxPackages_6_14_hardened.shufflecake (linuxKernel.packages.linux_6_14_hardened.shufflecake)
- linuxPackages_6_14_hardened.shufflecake.bin (linuxKernel.packages.linux_6_14_hardened.shufflecake.bin)
- linuxPackages_6_1_hardened.shufflecake (linuxKernel.packages.linux_6_1_hardened.shufflecake)
- linuxPackages_6_1_hardened.shufflecake.bin (linuxKernel.packages.linux_6_1_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_6.shufflecake
- linuxKernel.packages.linux_6_6.shufflecake.bin
- linuxPackages_6_6_hardened.shufflecake (linuxKernel.packages.linux_6_6_hardened.shufflecake)
- linuxPackages_6_6_hardened.shufflecake.bin (linuxKernel.packages.linux_6_6_hardened.shufflecake.bin)
- linuxPackages_ham.shufflecake (linuxKernel.packages.linux_ham.shufflecake)
- linuxPackages_ham.shufflecake.bin (linuxKernel.packages.linux_ham.shufflecake.bin)
- linuxPackages_latest-libre.shufflecake (linuxKernel.packages.linux_latest_libre.shufflecake)
- linuxPackages_latest-libre.shufflecake.bin (linuxKernel.packages.linux_latest_libre.shufflecake.bin)
- linuxPackages-libre.shufflecake (linuxKernel.packages.linux_libre.shufflecake)
- linuxPackages-libre.shufflecake.bin (linuxKernel.packages.linux_libre.shufflecake.bin)
