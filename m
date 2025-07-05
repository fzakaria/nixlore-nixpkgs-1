From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: support non-core btf mode
Date: Sat, 05 Jul 2025 11:17:26 +0000
Message-ID: <418733.c3038786939@nixpkgs.nixlore.dev>
In-Reply-To: <418733@nixpkgs.nixlore.dev>
References: <418733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418733#issuecomment-3038786939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 418733`

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/16087344439

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_13.ecapture
- linuxKernel.packages.linux_6_13_hardened.ecapture
- linuxKernel.packages.linux_6_14.ecapture
- linuxKernel.packages.linux_6_14_hardened.ecapture
- linuxKernel.packages.linux_ham.ecapture
- linuxPackages_6_13_hardened.ecapture
- linuxPackages_6_14_hardened.ecapture
- linuxPackages_ham.ecapture

  :white_check_mark: 19 packages built:

- ecapture
- linuxKernel.packages.linux_5_10.ecapture
- linuxPackages_5_10_hardened.ecapture (linuxKernel.packages.linux_5_10_hardened.ecapture)
- linuxKernel.packages.linux_5_15.ecapture
- linuxPackages_5_15_hardened.ecapture (linuxKernel.packages.linux_5_15_hardened.ecapture)
- linuxKernel.packages.linux_5_4.ecapture
- linuxKernel.packages.linux_6_1.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_12.ecapture)
- linuxPackages_hardened.ecapture (linuxPackages_6_12_hardened.ecapture)
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_6_15.ecapture)
- linuxPackages_6_1_hardened.ecapture (linuxKernel.packages.linux_6_1_hardened.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_6_6_hardened.ecapture (linuxKernel.packages.linux_6_6_hardened.ecapture)
- linuxPackages_latest-libre.ecapture (linuxKernel.packages.linux_latest_libre.ecapture)
- linuxPackages-libre.ecapture (linuxKernel.packages.linux_libre.ecapture)
- linuxPackages_lqx.ecapture (linuxKernel.packages.linux_lqx.ecapture)
- linuxPackages_xanmod.ecapture (linuxKernel.packages.linux_xanmod.ecapture)
- linuxPackages_xanmod_latest.ecapture (linuxKernel.packages.linux_xanmod_latest.ecapture, linuxPackages_xanmod_stable.ecapture)
- linuxPackages_zen.ecapture (linuxKernel.packages.linux_zen.ecapture)

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_13.ecapture
- linuxKernel.packages.linux_6_13_hardened.ecapture
- linuxKernel.packages.linux_6_14.ecapture
- linuxKernel.packages.linux_6_14_hardened.ecapture
- linuxKernel.packages.linux_ham.ecapture
- linuxPackages_6_13_hardened.ecapture
- linuxPackages_6_14_hardened.ecapture
- linuxPackages_ham.ecapture

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.ecapture

  :white_check_mark: 14 packages built:

- ecapture
- linuxKernel.packages.linux_5_10.ecapture
- linuxPackages_5_10_hardened.ecapture (linuxKernel.packages.linux_5_10_hardened.ecapture)
- linuxKernel.packages.linux_5_15.ecapture
- linuxPackages_5_15_hardened.ecapture (linuxKernel.packages.linux_5_15_hardened.ecapture)
- linuxKernel.packages.linux_6_1.ecapture
- linuxPackages.ecapture (linuxKernel.packages.linux_6_12.ecapture)
- linuxPackages_hardened.ecapture (linuxPackages_6_12_hardened.ecapture)
- linuxPackages_latest.ecapture (linuxKernel.packages.linux_6_15.ecapture)
- linuxPackages_6_1_hardened.ecapture (linuxKernel.packages.linux_6_1_hardened.ecapture)
- linuxKernel.packages.linux_6_6.ecapture
- linuxPackages_6_6_hardened.ecapture (linuxKernel.packages.linux_6_6_hardened.ecapture)
- linuxPackages_latest-libre.ecapture (linuxKernel.packages.linux_latest_libre.ecapture)
- linuxPackages-libre.ecapture (linuxKernel.packages.linux_libre.ecapture)
