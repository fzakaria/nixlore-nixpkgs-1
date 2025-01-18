From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] linuxPackages.nvidiaPackages.legacy_(390,470}: patch for linux 6.12
Date: Sat, 18 Jan 2025 13:15:25 +0000
Message-ID: <374669.c2599713953@nixpkgs.nixlore.dev>
In-Reply-To: <374669@nixpkgs.nixlore.dev>
References: <374669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374669#issuecomment-2599713953
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374669 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470.lib32

  :white_check_mark: 95 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_11_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_12.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy390)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy390.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy390.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy470.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy470.lib32)
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_libre.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy390
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470.lib32)
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470.lib32
