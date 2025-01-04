From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_latest{,open}: alias to nvidiaPackages.latest
Date: Sat, 04 Jan 2025 02:00:31 +0000
Message-ID: <370568.c2570002124@nixpkgs.nixlore.dev>
In-Reply-To: <370568@nixpkgs.nixlore.dev>
References: <370568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370568#issuecomment-2570002124
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 370568`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_latest_open
- linuxPackages_5_4_hardened.nvidia_x11_latest
- linuxPackages_5_4_hardened.nvidia_x11_latest.bin
- linuxPackages_5_4_hardened.nvidia_x11_latest.firmware
- linuxPackages_5_4_hardened.nvidia_x11_latest.lib32
- linuxPackages_5_4_hardened.nvidia_x11_latest_open

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_5_4.nvidia_x11_latest
- linuxKernel.packages.linux_5_4.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_latest_open

  :white_check_mark: 90 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_latest
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxPackages_5_10_hardened.nvidia_x11_latest (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest)
- linuxPackages_5_10_hardened.nvidia_x11_latest.bin (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest.bin)
- linuxPackages_5_10_hardened.nvidia_x11_latest.firmware (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest.firmware)
- linuxPackages_5_10_hardened.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest.lib32)
- linuxPackages_5_10_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_5_10_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_5_15.nvidia_x11_latest
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxPackages_5_15_hardened.nvidia_x11_latest (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest)
- linuxPackages_5_15_hardened.nvidia_x11_latest.bin (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest.bin)
- linuxPackages_5_15_hardened.nvidia_x11_latest.firmware (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest.firmware)
- linuxPackages_5_15_hardened.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest.lib32)
- linuxPackages_5_15_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_5_15_hardened.nvidia_x11_latest_open)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_11.nvidia_x11_latest
- linuxKernel.packages.linux_6_11.nvidia_x11_latest.bin
- linuxKernel.packages.linux_6_11.nvidia_x11_latest.firmware
- linuxKernel.packages.linux_6_11.nvidia_x11_latest.lib32
- linuxKernel.packages.linux_6_11.nvidia_x11_latest_open
- linuxPackages_6_11_hardened.nvidia_x11_latest (linuxKernel.packages.linux_6_11_hardened.nvidia_x11_latest)
- linuxPackages_6_11_hardened.nvidia_x11_latest.bin (linuxKernel.packages.linux_6_11_hardened.nvidia_x11_latest.bin)
- linuxPackages_6_11_hardened.nvidia_x11_latest.firmware (linuxKernel.packages.linux_6_11_hardened.nvidia_x11_latest.firmware)
- linuxPackages_6_11_hardened.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_6_11_hardened.nvidia_x11_latest.lib32)
- linuxPackages_6_11_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_11_hardened.nvidia_x11_latest_open)
- linuxPackages_latest.nvidia_x11_latest (linuxKernel.packages.linux_6_12.nvidia_x11_latest)
- linuxPackages_latest.nvidia_x11_latest.bin (linuxKernel.packages.linux_6_12.nvidia_x11_latest.bin)
- linuxPackages_latest.nvidia_x11_latest.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_latest.firmware)
- linuxPackages_latest.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_latest.lib32)
- linuxPackages_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12.nvidia_x11_latest_open)
- linuxPackages_6_12_hardened.nvidia_x11_latest (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest)
- linuxPackages_6_12_hardened.nvidia_x11_latest.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.bin)
- linuxPackages_6_12_hardened.nvidia_x11_latest.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.firmware)
- linuxPackages_6_12_hardened.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest.lib32)
- linuxPackages_6_12_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_latest_open)
- linuxPackages_6_1_hardened.nvidia_x11_latest (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest)
- linuxPackages_6_1_hardened.nvidia_x11_latest.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest.bin)
- linuxPackages_6_1_hardened.nvidia_x11_latest.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest.firmware)
- linuxPackages_6_1_hardened.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest.lib32)
- linuxPackages_6_1_hardened.nvidia_x11_latest_open (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_latest_open)
- linuxPackages.nvidia_x11_latest (linuxKernel.packages.linux_6_6.nvidia_x11_latest)
- linuxPackages.nvidia_x11_latest.bin (linuxKernel.packages.linux_6_6.nvidia_x11_latest.bin)
- linuxPackages.nvidia_x11_latest.firmware (linuxKernel.packages.linux_6_6.nvidia_x11_latest.firmware)
- linuxPackages.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_6_6.nvidia_x11_latest.lib32)
- linuxPackages.nvidia_x11_latest_open (linuxKernel.packages.linux_6_6.nvidia_x11_latest_open)
- linuxPackages_hardened.nvidia_x11_latest (linuxPackages_6_6_hardened.nvidia_x11_latest)
- linuxPackages_hardened.nvidia_x11_latest.bin (linuxPackages_6_6_hardened.nvidia_x11_latest.bin)
- linuxPackages_hardened.nvidia_x11_latest.firmware (linuxPackages_6_6_hardened.nvidia_x11_latest.firmware)
- linuxPackages_hardened.nvidia_x11_latest.lib32 (linuxPackages_6_6_hardened.nvidia_x11_latest.lib32)
- linuxPackages_hardened.nvidia_x11_latest_open (linuxPackages_6_6_hardened.nvidia_x11_latest_open)
- linuxPackages_latest-libre.nvidia_x11_latest (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest)
- linuxPackages_latest-libre.nvidia_x11_latest.bin (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest.bin)
- linuxPackages_latest-libre.nvidia_x11_latest.firmware (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest.firmware)
- linuxPackages_latest-libre.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest.lib32)
- linuxPackages_latest-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_latest_libre.nvidia_x11_latest_open)
- linuxPackages-libre.nvidia_x11_latest (linuxKernel.packages.linux_libre.nvidia_x11_latest)
- linuxPackages-libre.nvidia_x11_latest.bin (linuxKernel.packages.linux_libre.nvidia_x11_latest.bin)
- linuxPackages-libre.nvidia_x11_latest.firmware (linuxKernel.packages.linux_libre.nvidia_x11_latest.firmware)
- linuxPackages-libre.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_libre.nvidia_x11_latest.lib32)
- linuxPackages-libre.nvidia_x11_latest_open (linuxKernel.packages.linux_libre.nvidia_x11_latest_open)
- linuxPackages_lqx.nvidia_x11_latest (linuxKernel.packages.linux_lqx.nvidia_x11_latest)
- linuxPackages_lqx.nvidia_x11_latest.bin (linuxKernel.packages.linux_lqx.nvidia_x11_latest.bin)
- linuxPackages_lqx.nvidia_x11_latest.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_latest.firmware)
- linuxPackages_lqx.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_latest.lib32)
- linuxPackages_lqx.nvidia_x11_latest_open (linuxKernel.packages.linux_lqx.nvidia_x11_latest_open)
- linuxPackages_xanmod.nvidia_x11_latest (linuxKernel.packages.linux_xanmod.nvidia_x11_latest)
- linuxPackages_xanmod.nvidia_x11_latest.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_latest.bin)
- linuxPackages_xanmod.nvidia_x11_latest.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_latest.firmware)
- linuxPackages_xanmod.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_latest.lib32)
- linuxPackages_xanmod.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open)
- linuxPackages_xanmod_latest.nvidia_x11_latest (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest ,linuxPackages_xanmod_stable.nvidia_x11_latest)
- linuxPackages_xanmod_latest.nvidia_x11_latest.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.bin ,linuxPackages_xanmod_stable.nvidia_x11_latest.bin)
- linuxPackages_xanmod_latest.nvidia_x11_latest.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.firmware ,linuxPackages_xanmod_stable.nvidia_x11_latest.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest.lib32 ,linuxPackages_xanmod_stable.nvidia_x11_latest.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open ,linuxPackages_xanmod_stable.nvidia_x11_latest_open)
- linuxPackages_zen.nvidia_x11_latest (linuxKernel.packages.linux_zen.nvidia_x11_latest)
- linuxPackages_zen.nvidia_x11_latest.bin (linuxKernel.packages.linux_zen.nvidia_x11_latest.bin)
- linuxPackages_zen.nvidia_x11_latest.firmware (linuxKernel.packages.linux_zen.nvidia_x11_latest.firmware)
- linuxPackages_zen.nvidia_x11_latest.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_latest.lib32)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_latest_open)
