From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11.dc_535: 535.129.03
Date: Mon, 18 Dec 2023 18:09:57 +0000
Message-ID: <273876.c1861228725@nixpkgs.nixlore.dev>
In-Reply-To: <273876@nixpkgs.nixlore.dev>
References: <273876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273876#issuecomment-1861228725
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273876 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  4 packages failed to build:

- linuxKernel.packages.linux_testing_bcachefs.nvidia_dc_535
- linuxKernel.packages.linux_testing_bcachefs.nvidia_dc_535.bin
- linuxKernel.packages.linux_testing_bcachefs.nvidia_dc_535.firmware
- linuxKernel.packages.linux_testing_bcachefs.nvidia_dc_535.lib32

  76 packages built:

- linuxKernel.packages.linux_4_19.nvidia_dc_535
- linuxKernel.packages.linux_4_19.nvidia_dc_535.bin
- linuxKernel.packages.linux_4_19.nvidia_dc_535.firmware
- linuxKernel.packages.linux_4_19.nvidia_dc_535.lib32
- linuxKernel.packages.linux_4_19_hardened.nvidia_dc_535
- linuxKernel.packages.linux_4_19_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_4_19_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_10.nvidia_dc_535
- linuxKernel.packages.linux_5_10.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_10.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_10.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_10_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_15.nvidia_dc_535
- linuxKernel.packages.linux_5_15.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_15.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_15.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_15_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_4.nvidia_dc_535
- linuxKernel.packages.linux_5_4.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_4.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_4.nvidia_dc_535.lib32
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_5_4_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_1.nvidia_dc_535
- linuxKernel.packages.linux_6_1.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_1.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_1.nvidia_dc_535.lib32
- linuxKernel.packages.linux_hardened.nvidia_dc_535 (linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535)
- linuxKernel.packages.linux_hardened.nvidia_dc_535.bin (linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535.bin)
- linuxKernel.packages.linux_hardened.nvidia_dc_535.firmware (linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535.firmware)
- linuxKernel.packages.linux_hardened.nvidia_dc_535.lib32 (linuxKernel.packages.linux_6_1_hardened.nvidia_dc_535.lib32)
- linuxKernel.packages.linux_6_5.nvidia_dc_535
- linuxKernel.packages.linux_6_5.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_5.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_5.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_5_hardened.nvidia_dc_535
- linuxKernel.packages.linux_6_5_hardened.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_5_hardened.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_5_hardened.nvidia_dc_535.lib32
- linuxKernel.packages.linux_6_6.nvidia_dc_535
- linuxKernel.packages.linux_6_6.nvidia_dc_535.bin
- linuxKernel.packages.linux_6_6.nvidia_dc_535.firmware
- linuxKernel.packages.linux_6_6.nvidia_dc_535.lib32
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535.bin
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535.firmware
- linuxKernel.packages.linux_latest_libre.nvidia_dc_535.lib32
- linuxKernel.packages.linux_libre.nvidia_dc_535
- linuxKernel.packages.linux_libre.nvidia_dc_535.bin
- linuxKernel.packages.linux_libre.nvidia_dc_535.firmware
- linuxKernel.packages.linux_libre.nvidia_dc_535.lib32
- linuxKernel.packages.linux_lqx.nvidia_dc_535
- linuxKernel.packages.linux_lqx.nvidia_dc_535.bin
- linuxKernel.packages.linux_lqx.nvidia_dc_535.firmware
- linuxKernel.packages.linux_lqx.nvidia_dc_535.lib32
- linuxKernel.packages.linux_xanmod.nvidia_dc_535
- linuxKernel.packages.linux_xanmod.nvidia_dc_535.bin
- linuxKernel.packages.linux_xanmod.nvidia_dc_535.firmware
- linuxKernel.packages.linux_xanmod.nvidia_dc_535.lib32
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535 (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535.bin)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535.firmware (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535.firmware)
- linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535.lib32 (linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535.lib32)
- linuxKernel.packages.linux_zen.nvidia_dc_535
- linuxKernel.packages.linux_zen.nvidia_dc_535.bin
- linuxKernel.packages.linux_zen.nvidia_dc_535.firmware
- linuxKernel.packages.linux_zen.nvidia_dc_535.lib32
