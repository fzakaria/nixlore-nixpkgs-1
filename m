From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.linux_6_10.nvidia_x11_legacy390: compatible with kernel <= 6.10
Date: Sun, 25 Aug 2024 20:09:38 +0000
Message-ID: <337062.c2308977563@nixpkgs.nixlore.dev>
In-Reply-To: <337062@nixpkgs.nixlore.dev>
References: <337062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337062#issuecomment-2308977563
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 337062 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  38 packages built:

- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_4_19_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_10_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_15_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_5_4_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_1.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_10.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_10.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_1_hardened.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy390
- linuxKernel.packages.linux_6_6.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy390 (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy390)
- linuxKernel.packages.linux_hardened.nvidia_x11_legacy390.bin (linuxKernel.packages.linux_6_6_hardened.nvidia_x11_legacy390.bin)
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_latest_libre.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_libre.nvidia_x11_legacy390
- linuxKernel.packages.linux_libre.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy390
- linuxKernel.packages.linux_lqx.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390.bin
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390 (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390)
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390.bin (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390.bin)
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390.bin
