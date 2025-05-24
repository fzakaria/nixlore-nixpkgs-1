From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: fix build with kernel >= 6.13
Date: Sat, 24 May 2025 23:36:11 +0000
Message-ID: <384623.r2866644597@nixpkgs.nixlore.dev>
In-Reply-To: <384623@nixpkgs.nixlore.dev>
References: <384623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384623#pullrequestreview-2866644597
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 384623`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/15231866943

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.gasket
- linuxKernel.packages.linux_5_10_hardened.gasket
- linuxKernel.packages.linux_5_4.gasket
- linuxKernel.packages.linux_5_4_hardened.gasket
- linuxPackages_5_10_hardened.gasket
- linuxPackages_5_4_hardened.gasket

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_15.gasket
- linuxPackages_5_15_hardened.gasket (linuxKernel.packages.linux_5_15_hardened.gasket)
- linuxKernel.packages.linux_6_1.gasket
- linuxPackages.gasket (linuxKernel.packages.linux_6_12.gasket)
- linuxPackages_hardened.gasket (linuxPackages_6_12_hardened.gasket)
- linuxKernel.packages.linux_6_13.gasket
- linuxPackages_6_13_hardened.gasket (linuxKernel.packages.linux_6_13_hardened.gasket)
- linuxPackages_latest.gasket (linuxKernel.packages.linux_6_14.gasket)
- linuxPackages_6_1_hardened.gasket (linuxKernel.packages.linux_6_1_hardened.gasket)
- linuxKernel.packages.linux_6_6.gasket
- linuxPackages_6_6_hardened.gasket (linuxKernel.packages.linux_6_6_hardened.gasket)
- linuxPackages_ham.gasket (linuxKernel.packages.linux_ham.gasket)
- linuxPackages_latest-libre.gasket (linuxKernel.packages.linux_latest_libre.gasket)
- linuxPackages-libre.gasket (linuxKernel.packages.linux_libre.gasket)
- linuxPackages_lqx.gasket (linuxKernel.packages.linux_lqx.gasket)
- linuxPackages_xanmod.gasket (linuxKernel.packages.linux_xanmod.gasket)
- linuxPackages_xanmod_latest.gasket (linuxKernel.packages.linux_xanmod_latest.gasket, linuxPackages_xanmod_stable.gasket)
- linuxPackages_zen.gasket (linuxKernel.packages.linux_zen.gasket)

---
### `aarch64-linux`

  :fast_forward: 16 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.gasket
- linuxKernel.packages.linux_5_10_hardened.gasket
- linuxKernel.packages.linux_5_4.gasket
- linuxKernel.packages.linux_5_4_hardened.gasket
- linuxKernel.packages.linux_lqx.gasket
- linuxKernel.packages.linux_xanmod.gasket
- linuxKernel.packages.linux_xanmod_latest.gasket
- linuxKernel.packages.linux_xanmod_stable.gasket
- linuxKernel.packages.linux_zen.gasket
- linuxPackages_5_10_hardened.gasket
- linuxPackages_5_4_hardened.gasket
- linuxPackages_lqx.gasket
- linuxPackages_xanmod.gasket
- linuxPackages_xanmod_latest.gasket
- linuxPackages_xanmod_stable.gasket
- linuxPackages_zen.gasket

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_5_15.gasket
- linuxPackages_5_15_hardened.gasket (linuxKernel.packages.linux_5_15_hardened.gasket)
- linuxKernel.packages.linux_6_1.gasket
- linuxPackages.gasket (linuxKernel.packages.linux_6_12.gasket)
- linuxPackages_hardened.gasket (linuxPackages_6_12_hardened.gasket)
- linuxKernel.packages.linux_6_13.gasket
- linuxPackages_6_13_hardened.gasket (linuxKernel.packages.linux_6_13_hardened.gasket)
- linuxPackages_latest.gasket (linuxKernel.packages.linux_6_14.gasket)
- linuxPackages_6_1_hardened.gasket (linuxKernel.packages.linux_6_1_hardened.gasket)
- linuxKernel.packages.linux_6_6.gasket
- linuxPackages_6_6_hardened.gasket (linuxKernel.packages.linux_6_6_hardened.gasket)
- linuxPackages_ham.gasket (linuxKernel.packages.linux_ham.gasket)
- linuxPackages_latest-libre.gasket (linuxKernel.packages.linux_latest_libre.gasket)
- linuxPackages-libre.gasket (linuxKernel.packages.linux_libre.gasket)

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
