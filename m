From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timetrap: fix build
Date: Tue, 31 Dec 2024 10:55:22 +0000
Message-ID: <369600.c2566344523@nixpkgs.nixlore.dev>
In-Reply-To: <369600@nixpkgs.nixlore.dev>
References: <369600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369600#issuecomment-2566344523
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369600`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.prl-tools
- linuxPackages_5_4_hardened.prl-tools

  :x: 6 packages failed to build:

- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_6_12_hardened.prl-tools (linuxKernel.packages.linux_6_12_hardened.prl-tools)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools ,linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)

  :white_check_mark: 15 packages built:

- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxKernel.packages.linux_6_11.prl-tools
- linuxPackages_6_11_hardened.prl-tools (linuxKernel.packages.linux_6_11_hardened.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_6.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_6_hardened.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- schleuder
- timetrap
