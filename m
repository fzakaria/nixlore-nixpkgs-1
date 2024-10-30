From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.154.05 -> 535.216.01
Date: Wed, 30 Oct 2024 22:09:50 +0000
Message-ID: <352468.c2448543129@nixpkgs.nixlore.dev>
In-Reply-To: <352468@nixpkgs.nixlore.dev>
References: <352468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352468#issuecomment-2448543129
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352468`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy535.lib32

  :white_check_mark: 64 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_11.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_libre.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy535.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy535.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy535.lib32)
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.firmware
- linuxKernel.packages.linux_zen.nvidia_x11_legacy535.lib32
