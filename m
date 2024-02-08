From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shufflecake: init at 0.4.4
Date: Thu, 08 Feb 2024 21:38:31 +0000
Message-ID: <275805.c1934974277@nixpkgs.nixlore.dev>
In-Reply-To: <275805@nixpkgs.nixlore.dev>
References: <275805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275805#issuecomment-1934974277
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275805` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- linuxKernel.packages.linux_4_19.shufflecake
- linuxKernel.packages.linux_4_19.shufflecake.bin
- linuxKernel.packages.linux_4_19_hardened.shufflecake
- linuxKernel.packages.linux_4_19_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_10.shufflecake
- linuxKernel.packages.linux_5_10.shufflecake.bin
- linuxKernel.packages.linux_5_10_hardened.shufflecake
- linuxKernel.packages.linux_5_10_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_15.shufflecake
- linuxKernel.packages.linux_5_15.shufflecake.bin
- linuxKernel.packages.linux_5_15_hardened.shufflecake
- linuxKernel.packages.linux_5_15_hardened.shufflecake.bin
- linuxKernel.packages.linux_5_4.shufflecake
- linuxKernel.packages.linux_5_4.shufflecake.bin
- linuxKernel.packages.linux_5_4_hardened.shufflecake
- linuxKernel.packages.linux_5_4_hardened.shufflecake.bin

  28 packages built:

- linuxKernel.packages.linux_6_1.shufflecake
- linuxKernel.packages.linux_6_1.shufflecake.bin
- linuxKernel.packages.linux_hardened.shufflecake (linuxKernel.packages.linux_6_1_hardened.shufflecake)
- linuxKernel.packages.linux_hardened.shufflecake.bin (linuxKernel.packages.linux_6_1_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_5.shufflecake
- linuxKernel.packages.linux_6_5.shufflecake.bin
- linuxKernel.packages.linux_6_5_hardened.shufflecake
- linuxKernel.packages.linux_6_5_hardened.shufflecake.bin
- linuxKernel.packages.linux_6_6.shufflecake
- linuxKernel.packages.linux_6_6.shufflecake.bin
- linuxKernel.packages.linux_6_6_hardened.shufflecake
- linuxKernel.packages.linux_6_6_hardened.shufflecake.bin
- linuxKernel.packages.linux_6_7.shufflecake
- linuxKernel.packages.linux_6_7.shufflecake.bin
- linuxKernel.packages.linux_6_7_hardened.shufflecake
- linuxKernel.packages.linux_6_7_hardened.shufflecake.bin
- linuxKernel.packages.linux_latest_libre.shufflecake
- linuxKernel.packages.linux_latest_libre.shufflecake.bin
- linuxKernel.packages.linux_libre.shufflecake
- linuxKernel.packages.linux_libre.shufflecake.bin
- linuxKernel.packages.linux_lqx.shufflecake
- linuxKernel.packages.linux_lqx.shufflecake.bin
- linuxKernel.packages.linux_xanmod.shufflecake
- linuxKernel.packages.linux_xanmod.shufflecake.bin
- linuxKernel.packages.linux_xanmod_latest.shufflecake (linuxKernel.packages.linux_xanmod_stable.shufflecake)
- linuxKernel.packages.linux_xanmod_latest.shufflecake.bin (linuxKernel.packages.linux_xanmod_stable.shufflecake.bin)
- linuxKernel.packages.linux_zen.shufflecake
- linuxKernel.packages.linux_zen.shufflecake.bin
