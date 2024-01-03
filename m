From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_340: fix up to kernel 6.7
Date: Wed, 03 Jan 2024 13:52:08 +0000
Message-ID: <278476.c1875403196@nixpkgs.nixlore.dev>
In-Reply-To: <278476@nixpkgs.nixlore.dev>
References: <278476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278476#issuecomment-1875403196
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 278476 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- linuxKernel.packages.linux_4_19.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340
- linuxKernel.packages.linux_testing_bcachefs.nvidia_x11_legacy340.bin

  32 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy340 (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy340)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy340.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy340.bin)
- linuxKernel.packages.linux_6_5.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_5.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_5_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy340
- linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy340
- linuxKernel.packages.linux_libre.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy340
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340.bin
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340.bin)
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340.bin
