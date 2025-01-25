From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8126: init at 10.014.01
Date: Sat, 25 Jan 2025 19:56:09 +0000
Message-ID: <376766.c2614081498@nixpkgs.nixlore.dev>
In-Reply-To: <376766@nixpkgs.nixlore.dev>
References: <376766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376766#issuecomment-2614081498
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376766`

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/12967932486

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.r8126
- linuxPackages_5_4_hardened.r8126

  :x: 1 package failed to build:

- linuxPackages_latest-libre.r8126 (linuxKernel.packages.linux_latest_libre.r8126)

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_5_10.r8126
- linuxPackages_5_10_hardened.r8126 (linuxKernel.packages.linux_5_10_hardened.r8126)
- linuxKernel.packages.linux_5_15.r8126
- linuxPackages_5_15_hardened.r8126 (linuxKernel.packages.linux_5_15_hardened.r8126)
- linuxKernel.packages.linux_5_4.r8126
- linuxKernel.packages.linux_6_1.r8126
- linuxKernel.packages.linux_6_11.r8126
- linuxPackages_6_11_hardened.r8126 (linuxKernel.packages.linux_6_11_hardened.r8126)
- linuxPackages.r8126 (linuxKernel.packages.linux_6_12.r8126)
- linuxPackages_hardened.r8126 (linuxPackages_6_12_hardened.r8126)
- linuxPackages_latest.r8126 (linuxKernel.packages.linux_6_13.r8126)
- linuxPackages_6_1_hardened.r8126 (linuxKernel.packages.linux_6_1_hardened.r8126)
- linuxKernel.packages.linux_6_6.r8126
- linuxPackages_6_6_hardened.r8126 (linuxKernel.packages.linux_6_6_hardened.r8126)
- linuxPackages-libre.r8126 (linuxKernel.packages.linux_libre.r8126)
- linuxPackages_lqx.r8126 (linuxKernel.packages.linux_lqx.r8126)
- linuxPackages_xanmod.r8126 (linuxKernel.packages.linux_xanmod.r8126)
- linuxPackages_xanmod_latest.r8126 (linuxKernel.packages.linux_xanmod_latest.r8126 ,linuxPackages_xanmod_stable.r8126)
- linuxPackages_zen.r8126 (linuxKernel.packages.linux_zen.r8126)

---
### `aarch64-linux`

  :fast_forward: 12 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.r8126
- linuxKernel.packages.linux_lqx.r8126
- linuxKernel.packages.linux_xanmod.r8126
- linuxKernel.packages.linux_xanmod_latest.r8126
- linuxKernel.packages.linux_xanmod_stable.r8126
- linuxKernel.packages.linux_zen.r8126
- linuxPackages_5_4_hardened.r8126
- linuxPackages_lqx.r8126
- linuxPackages_xanmod.r8126
- linuxPackages_xanmod_latest.r8126
- linuxPackages_xanmod_stable.r8126
- linuxPackages_zen.r8126

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_4.r8126
- linuxPackages_latest-libre.r8126 (linuxKernel.packages.linux_latest_libre.r8126)

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_5_10.r8126
- linuxPackages_5_10_hardened.r8126 (linuxKernel.packages.linux_5_10_hardened.r8126)
- linuxKernel.packages.linux_5_15.r8126
- linuxPackages_5_15_hardened.r8126 (linuxKernel.packages.linux_5_15_hardened.r8126)
- linuxKernel.packages.linux_6_1.r8126
- linuxKernel.packages.linux_6_11.r8126
- linuxPackages_6_11_hardened.r8126 (linuxKernel.packages.linux_6_11_hardened.r8126)
- linuxPackages.r8126 (linuxKernel.packages.linux_6_12.r8126)
- linuxPackages_hardened.r8126 (linuxPackages_6_12_hardened.r8126)
- linuxPackages_latest.r8126 (linuxKernel.packages.linux_6_13.r8126)
- linuxPackages_6_1_hardened.r8126 (linuxKernel.packages.linux_6_1_hardened.r8126)
- linuxKernel.packages.linux_6_6.r8126
- linuxPackages_6_6_hardened.r8126 (linuxKernel.packages.linux_6_6_hardened.r8126)
- linuxPackages-libre.r8126 (linuxKernel.packages.linux_libre.r8126)
