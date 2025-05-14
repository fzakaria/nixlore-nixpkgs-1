From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8189es: 2024-01-21 -> 2025-04-29, linuxPackages.rtl8189fs: 2024-01-22 -> 2025-05-04
Date: Wed, 14 May 2025 21:54:29 +0000
Message-ID: <406218.c2881674973@nixpkgs.nixlore.dev>
In-Reply-To: <406218@nixpkgs.nixlore.dev>
References: <406218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406218#issuecomment-2881674973
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406218`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15029825206

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8189es
- linuxKernel.packages.linux_5_4_hardened.rtl8189fs
- linuxPackages_5_4_hardened.rtl8189es
- linuxPackages_5_4_hardened.rtl8189fs

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.rtl8189es
- linuxKernel.packages.linux_5_10.rtl8189fs

  :white_check_mark: 40 packages built:

- linuxPackages_5_10_hardened.rtl8189es (linuxKernel.packages.linux_5_10_hardened.rtl8189es)
- linuxPackages_5_10_hardened.rtl8189fs (linuxKernel.packages.linux_5_10_hardened.rtl8189fs)
- linuxKernel.packages.linux_5_15.rtl8189es
- linuxKernel.packages.linux_5_15.rtl8189fs
- linuxPackages_5_15_hardened.rtl8189es (linuxKernel.packages.linux_5_15_hardened.rtl8189es)
- linuxPackages_5_15_hardened.rtl8189fs (linuxKernel.packages.linux_5_15_hardened.rtl8189fs)
- linuxKernel.packages.linux_5_4.rtl8189es
- linuxKernel.packages.linux_5_4.rtl8189fs
- linuxKernel.packages.linux_6_1.rtl8189es
- linuxKernel.packages.linux_6_1.rtl8189fs
- linuxPackages.rtl8189es (linuxKernel.packages.linux_6_12.rtl8189es)
- linuxPackages.rtl8189fs (linuxKernel.packages.linux_6_12.rtl8189fs)
- linuxPackages_hardened.rtl8189es (linuxPackages_6_12_hardened.rtl8189es)
- linuxPackages_hardened.rtl8189fs (linuxPackages_6_12_hardened.rtl8189fs)
- linuxKernel.packages.linux_6_13.rtl8189es
- linuxKernel.packages.linux_6_13.rtl8189fs
- linuxPackages_6_13_hardened.rtl8189es (linuxKernel.packages.linux_6_13_hardened.rtl8189es)
- linuxPackages_6_13_hardened.rtl8189fs (linuxKernel.packages.linux_6_13_hardened.rtl8189fs)
- linuxPackages_latest.rtl8189es (linuxKernel.packages.linux_6_14.rtl8189es)
- linuxPackages_latest.rtl8189fs (linuxKernel.packages.linux_6_14.rtl8189fs)
- linuxPackages_6_1_hardened.rtl8189es (linuxKernel.packages.linux_6_1_hardened.rtl8189es)
- linuxPackages_6_1_hardened.rtl8189fs (linuxKernel.packages.linux_6_1_hardened.rtl8189fs)
- linuxKernel.packages.linux_6_6.rtl8189es
- linuxKernel.packages.linux_6_6.rtl8189fs
- linuxPackages_6_6_hardened.rtl8189es (linuxKernel.packages.linux_6_6_hardened.rtl8189es)
- linuxPackages_6_6_hardened.rtl8189fs (linuxKernel.packages.linux_6_6_hardened.rtl8189fs)
- linuxPackages_ham.rtl8189es (linuxKernel.packages.linux_ham.rtl8189es)
- linuxPackages_ham.rtl8189fs (linuxKernel.packages.linux_ham.rtl8189fs)
- linuxPackages_latest-libre.rtl8189es (linuxKernel.packages.linux_latest_libre.rtl8189es)
- linuxPackages_latest-libre.rtl8189fs (linuxKernel.packages.linux_latest_libre.rtl8189fs)
- linuxPackages-libre.rtl8189es (linuxKernel.packages.linux_libre.rtl8189es)
- linuxPackages-libre.rtl8189fs (linuxKernel.packages.linux_libre.rtl8189fs)
- linuxPackages_lqx.rtl8189es (linuxKernel.packages.linux_lqx.rtl8189es)
- linuxPackages_lqx.rtl8189fs (linuxKernel.packages.linux_lqx.rtl8189fs)
- linuxPackages_xanmod.rtl8189es (linuxKernel.packages.linux_xanmod.rtl8189es)
- linuxPackages_xanmod.rtl8189fs (linuxKernel.packages.linux_xanmod.rtl8189fs)
- linuxPackages_xanmod_latest.rtl8189es (linuxKernel.packages.linux_xanmod_latest.rtl8189es, linuxPackages_xanmod_stable.rtl8189es)
- linuxPackages_xanmod_latest.rtl8189fs (linuxKernel.packages.linux_xanmod_latest.rtl8189fs, linuxPackages_xanmod_stable.rtl8189fs)
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)
- linuxPackages_zen.rtl8189fs (linuxKernel.packages.linux_zen.rtl8189fs)

---
### `aarch64-linux`

  :fast_forward: 24 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8189es
- linuxKernel.packages.linux_5_4_hardened.rtl8189fs
- linuxKernel.packages.linux_lqx.rtl8189es
- linuxKernel.packages.linux_lqx.rtl8189fs
- linuxKernel.packages.linux_xanmod.rtl8189es
- linuxKernel.packages.linux_xanmod.rtl8189fs
- linuxKernel.packages.linux_xanmod_latest.rtl8189es
- linuxKernel.packages.linux_xanmod_latest.rtl8189fs
- linuxKernel.packages.linux_xanmod_stable.rtl8189es
- linuxKernel.packages.linux_xanmod_stable.rtl8189fs
- linuxKernel.packages.linux_zen.rtl8189es
- linuxKernel.packages.linux_zen.rtl8189fs
- linuxPackages_5_4_hardened.rtl8189es
- linuxPackages_5_4_hardened.rtl8189fs
- linuxPackages_lqx.rtl8189es
- linuxPackages_lqx.rtl8189fs
- linuxPackages_xanmod.rtl8189es
- linuxPackages_xanmod.rtl8189fs
- linuxPackages_xanmod_latest.rtl8189es
- linuxPackages_xanmod_latest.rtl8189fs
- linuxPackages_xanmod_stable.rtl8189es
- linuxPackages_xanmod_stable.rtl8189fs
- linuxPackages_zen.rtl8189es
- linuxPackages_zen.rtl8189fs

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_4.rtl8189es
- linuxKernel.packages.linux_5_4.rtl8189fs

  :white_check_mark: 32 packages built:

- linuxKernel.packages.linux_5_10.rtl8189es
- linuxKernel.packages.linux_5_10.rtl8189fs
- linuxPackages_5_10_hardened.rtl8189es (linuxKernel.packages.linux_5_10_hardened.rtl8189es)
- linuxPackages_5_10_hardened.rtl8189fs (linuxKernel.packages.linux_5_10_hardened.rtl8189fs)
- linuxKernel.packages.linux_5_15.rtl8189es
- linuxKernel.packages.linux_5_15.rtl8189fs
- linuxPackages_5_15_hardened.rtl8189es (linuxKernel.packages.linux_5_15_hardened.rtl8189es)
- linuxPackages_5_15_hardened.rtl8189fs (linuxKernel.packages.linux_5_15_hardened.rtl8189fs)
- linuxKernel.packages.linux_6_1.rtl8189es
- linuxKernel.packages.linux_6_1.rtl8189fs
- linuxPackages.rtl8189es (linuxKernel.packages.linux_6_12.rtl8189es)
- linuxPackages.rtl8189fs (linuxKernel.packages.linux_6_12.rtl8189fs)
- linuxPackages_hardened.rtl8189es (linuxPackages_6_12_hardened.rtl8189es)
- linuxPackages_hardened.rtl8189fs (linuxPackages_6_12_hardened.rtl8189fs)
- linuxKernel.packages.linux_6_13.rtl8189es
- linuxKernel.packages.linux_6_13.rtl8189fs
- linuxPackages_6_13_hardened.rtl8189es (linuxKernel.packages.linux_6_13_hardened.rtl8189es)
- linuxPackages_6_13_hardened.rtl8189fs (linuxKernel.packages.linux_6_13_hardened.rtl8189fs)
- linuxPackages_latest.rtl8189es (linuxKernel.packages.linux_6_14.rtl8189es)
- linuxPackages_latest.rtl8189fs (linuxKernel.packages.linux_6_14.rtl8189fs)
- linuxPackages_6_1_hardened.rtl8189es (linuxKernel.packages.linux_6_1_hardened.rtl8189es)
- linuxPackages_6_1_hardened.rtl8189fs (linuxKernel.packages.linux_6_1_hardened.rtl8189fs)
- linuxKernel.packages.linux_6_6.rtl8189es
- linuxKernel.packages.linux_6_6.rtl8189fs
- linuxPackages_6_6_hardened.rtl8189es (linuxKernel.packages.linux_6_6_hardened.rtl8189es)
- linuxPackages_6_6_hardened.rtl8189fs (linuxKernel.packages.linux_6_6_hardened.rtl8189fs)
- linuxPackages_ham.rtl8189es (linuxKernel.packages.linux_ham.rtl8189es)
- linuxPackages_ham.rtl8189fs (linuxKernel.packages.linux_ham.rtl8189fs)
- linuxPackages_latest-libre.rtl8189es (linuxKernel.packages.linux_latest_libre.rtl8189es)
- linuxPackages_latest-libre.rtl8189fs (linuxKernel.packages.linux_latest_libre.rtl8189fs)
- linuxPackages-libre.rtl8189es (linuxKernel.packages.linux_libre.rtl8189es)
- linuxPackages-libre.rtl8189fs (linuxKernel.packages.linux_libre.rtl8189fs)
