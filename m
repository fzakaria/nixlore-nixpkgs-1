From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: unstable-2023-11-23 -> 0.12.7-unstable-2024-02-12
Date: Wed, 13 Mar 2024 10:19:18 +0000
Message-ID: <295569.c1994038579@nixpkgs.nixlore.dev>
In-Reply-To: <295569@nixpkgs.nixlore.dev>
References: <295569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295569#issuecomment-1994038579
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 295569` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxKernel.packages.linux_latest_libre.v4l2loopback
- linuxKernel.packages.linux_latest_libre.v4l2loopback.bin

  40 packages built:

- linuxKernel.packages.linux_4_19.v4l2loopback
- linuxKernel.packages.linux_4_19.v4l2loopback.bin
- linuxKernel.packages.linux_4_19_hardened.v4l2loopback
- linuxKernel.packages.linux_4_19_hardened.v4l2loopback.bin
- linuxKernel.packages.linux_5_10.v4l2loopback
- linuxKernel.packages.linux_5_10.v4l2loopback.bin
- linuxKernel.packages.linux_5_10_hardened.v4l2loopback
- linuxKernel.packages.linux_5_10_hardened.v4l2loopback.bin
- linuxKernel.packages.linux_5_15.v4l2loopback
- linuxKernel.packages.linux_5_15.v4l2loopback.bin
- linuxKernel.packages.linux_5_15_hardened.v4l2loopback
- linuxKernel.packages.linux_5_15_hardened.v4l2loopback.bin
- linuxKernel.packages.linux_5_4.v4l2loopback
- linuxKernel.packages.linux_5_4.v4l2loopback.bin
- linuxKernel.packages.linux_5_4_hardened.v4l2loopback
- linuxKernel.packages.linux_5_4_hardened.v4l2loopback.bin
- linuxKernel.packages.linux_6_1.v4l2loopback
- linuxKernel.packages.linux_6_1.v4l2loopback.bin
- linuxKernel.packages.linux_6_1_hardened.v4l2loopback
- linuxKernel.packages.linux_6_1_hardened.v4l2loopback.bin
- linuxKernel.packages.linux_6_6.v4l2loopback
- linuxKernel.packages.linux_6_6.v4l2loopback.bin
- linuxKernel.packages.linux_hardened.v4l2loopback (linuxKernel.packages.linux_6_6_hardened.v4l2loopback)
- linuxKernel.packages.linux_hardened.v4l2loopback.bin (linuxKernel.packages.linux_6_6_hardened.v4l2loopback.bin)
- linuxKernel.packages.linux_6_7.v4l2loopback
- linuxKernel.packages.linux_6_7.v4l2loopback.bin
- linuxKernel.packages.linux_6_7_hardened.v4l2loopback
- linuxKernel.packages.linux_6_7_hardened.v4l2loopback.bin
- linuxKernel.packages.linux_6_8.v4l2loopback
- linuxKernel.packages.linux_6_8.v4l2loopback.bin
- linuxKernel.packages.linux_libre.v4l2loopback
- linuxKernel.packages.linux_libre.v4l2loopback.bin
- linuxKernel.packages.linux_lqx.v4l2loopback
- linuxKernel.packages.linux_lqx.v4l2loopback.bin
- linuxKernel.packages.linux_xanmod.v4l2loopback
- linuxKernel.packages.linux_xanmod.v4l2loopback.bin
- linuxKernel.packages.linux_xanmod_latest.v4l2loopback (linuxKernel.packages.linux_xanmod_stable.v4l2loopback)
- linuxKernel.packages.linux_xanmod_latest.v4l2loopback.bin (linuxKernel.packages.linux_xanmod_stable.v4l2loopback.bin)
- linuxKernel.packages.linux_zen.v4l2loopback
- linuxKernel.packages.linux_zen.v4l2loopback.bin
