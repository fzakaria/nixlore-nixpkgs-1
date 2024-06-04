From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_470: 470.239.06 -> 470.256.02
Date: Tue, 04 Jun 2024 14:59:57 +0000
Message-ID: <317207.c2147759320@nixpkgs.nixlore.dev>
In-Reply-To: <317207@nixpkgs.nixlore.dev>
References: <317207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317207#issuecomment-2147759320
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 317207 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  66 packages built:

- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy470)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy470.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy470.lib32 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy470.lib32)
- linuxKernel.packages.linux_6_8.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_8.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_8.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_8_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_9.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_9.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_9.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_legacy470
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_6_9_hardened.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470.lib32)
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470.bin
- linuxKernel.packages.linux_zen.nvidia_x11_legacy470.lib32
