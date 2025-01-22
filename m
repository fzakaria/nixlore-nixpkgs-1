From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.rtl8821ce: fix build
Date: Wed, 22 Jan 2025 14:29:50 +0000
Message-ID: <375844.c2607400359@nixpkgs.nixlore.dev>
In-Reply-To: <375844@nixpkgs.nixlore.dev>
References: <375844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375844#issuecomment-2607400359
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375844`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.rtl8821ce
- linuxPackages_5_4_hardened.rtl8821ce

  :x: 2 packages failed to build:

- linuxPackages_latest.rtl8821ce (linuxKernel.packages.linux_6_13.rtl8821ce)
- linuxPackages_latest-libre.rtl8821ce (linuxKernel.packages.linux_latest_libre.rtl8821ce)

  :white_check_mark: 18 packages built:

- linuxKernel.packages.linux_5_10.rtl8821ce
- linuxPackages_5_10_hardened.rtl8821ce (linuxKernel.packages.linux_5_10_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_15.rtl8821ce
- linuxPackages_5_15_hardened.rtl8821ce (linuxKernel.packages.linux_5_15_hardened.rtl8821ce)
- linuxKernel.packages.linux_5_4.rtl8821ce
- linuxKernel.packages.linux_6_1.rtl8821ce
- linuxKernel.packages.linux_6_11.rtl8821ce
- linuxPackages_6_11_hardened.rtl8821ce (linuxKernel.packages.linux_6_11_hardened.rtl8821ce)
- linuxPackages.rtl8821ce (linuxKernel.packages.linux_6_12.rtl8821ce)
- linuxPackages_hardened.rtl8821ce (linuxPackages_6_12_hardened.rtl8821ce)
- linuxPackages_6_1_hardened.rtl8821ce (linuxKernel.packages.linux_6_1_hardened.rtl8821ce)
- linuxKernel.packages.linux_6_6.rtl8821ce
- linuxPackages_6_6_hardened.rtl8821ce (linuxKernel.packages.linux_6_6_hardened.rtl8821ce)
- linuxPackages-libre.rtl8821ce (linuxKernel.packages.linux_libre.rtl8821ce)
- linuxPackages_lqx.rtl8821ce (linuxKernel.packages.linux_lqx.rtl8821ce)
- linuxPackages_xanmod.rtl8821ce (linuxKernel.packages.linux_xanmod.rtl8821ce)
- linuxPackages_xanmod_latest.rtl8821ce (linuxKernel.packages.linux_xanmod_latest.rtl8821ce ,linuxPackages_xanmod_stable.rtl8821ce)
- linuxPackages_zen.rtl8821ce (linuxKernel.packages.linux_zen.rtl8821ce)
