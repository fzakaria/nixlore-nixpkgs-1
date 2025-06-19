From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw88: 0-unstable-2024-08-22 -> 0-unstable-2025-05-08
Date: Thu, 19 Jun 2025 03:30:23 +0000
Message-ID: <417954.c2986475995@nixpkgs.nixlore.dev>
In-Reply-To: <417954@nixpkgs.nixlore.dev>
References: <417954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417954#issuecomment-2986475995
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really sure what to do with these failures...

## `nixpkgs-review` result for [#417954](https://github.com/NixOS/nixpkgs/pull/417954)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 417954 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/15743402048

---
### `x86_64-linux` (sandbox = true)

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_10.rtw88
- linuxPackages-libre.rtw88 (linuxKernel.packages.linux_libre.rtw88)
- linuxPackages_lqx.rtw88 (linuxKernel.packages.linux_lqx.rtw88)

  :white_check_mark: 20 packages built:

- linuxPackages_5_10_hardened.rtw88 (linuxKernel.packages.linux_5_10_hardened.rtw88)
- linuxKernel.packages.linux_5_15.rtw88
- linuxPackages_5_15_hardened.rtw88 (linuxKernel.packages.linux_5_15_hardened.rtw88)
- linuxKernel.packages.linux_5_4.rtw88
- linuxKernel.packages.linux_6_1.rtw88
- linuxPackages.rtw88 (linuxKernel.packages.linux_6_12.rtw88)
- linuxPackages_hardened.rtw88 (linuxPackages_6_12_hardened.rtw88)
- linuxKernel.packages.linux_6_13.rtw88
- linuxPackages_6_13_hardened.rtw88 (linuxKernel.packages.linux_6_13_hardened.rtw88)
- linuxKernel.packages.linux_6_14.rtw88
- linuxPackages_6_14_hardened.rtw88 (linuxKernel.packages.linux_6_14_hardened.rtw88)
- linuxPackages_latest.rtw88 (linuxKernel.packages.linux_6_15.rtw88)
- linuxPackages_6_1_hardened.rtw88 (linuxKernel.packages.linux_6_1_hardened.rtw88)
- linuxKernel.packages.linux_6_6.rtw88
- linuxPackages_6_6_hardened.rtw88 (linuxKernel.packages.linux_6_6_hardened.rtw88)
- linuxPackages_ham.rtw88 (linuxKernel.packages.linux_ham.rtw88)
- linuxPackages_latest-libre.rtw88 (linuxKernel.packages.linux_latest_libre.rtw88)
- linuxPackages_xanmod.rtw88 (linuxKernel.packages.linux_xanmod.rtw88)
- linuxPackages_xanmod_latest.rtw88 (linuxKernel.packages.linux_xanmod_latest.rtw88, linuxPackages_xanmod_stable.rtw88)
- linuxPackages_zen.rtw88 (linuxKernel.packages.linux_zen.rtw88)

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.rtw88

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_10.rtw88
- linuxPackages_5_10_hardened.rtw88 (linuxKernel.packages.linux_5_10_hardened.rtw88)
- linuxKernel.packages.linux_5_15.rtw88
- linuxPackages_5_15_hardened.rtw88 (linuxKernel.packages.linux_5_15_hardened.rtw88)
- linuxKernel.packages.linux_6_1.rtw88
- linuxPackages.rtw88 (linuxKernel.packages.linux_6_12.rtw88)
- linuxPackages_hardened.rtw88 (linuxPackages_6_12_hardened.rtw88)
- linuxKernel.packages.linux_6_13.rtw88
- linuxPackages_6_13_hardened.rtw88 (linuxKernel.packages.linux_6_13_hardened.rtw88)
- linuxKernel.packages.linux_6_14.rtw88
- linuxPackages_6_14_hardened.rtw88 (linuxKernel.packages.linux_6_14_hardened.rtw88)
- linuxPackages_latest.rtw88 (linuxKernel.packages.linux_6_15.rtw88)
- linuxPackages_6_1_hardened.rtw88 (linuxKernel.packages.linux_6_1_hardened.rtw88)
- linuxKernel.packages.linux_6_6.rtw88
- linuxPackages_6_6_hardened.rtw88 (linuxKernel.packages.linux_6_6_hardened.rtw88)
- linuxPackages_ham.rtw88 (linuxKernel.packages.linux_ham.rtw88)
- linuxPackages_latest-libre.rtw88 (linuxKernel.packages.linux_latest_libre.rtw88)
- linuxPackages-libre.rtw88 (linuxKernel.packages.linux_libre.rtw88)
