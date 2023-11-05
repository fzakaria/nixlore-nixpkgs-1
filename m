From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.7.3 -> 3.8.2
Date: Sun, 05 Nov 2023 12:14:40 +0000
Message-ID: <265633.c1793720085@nixpkgs.nixlore.dev>
In-Reply-To: <265633@nixpkgs.nixlore.dev>
References: <265633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265633#issuecomment-1793720085
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran nixpkgs-review, three packages failed to build, but one I already fixed: opensmtpd.
I upgraded it to the latest portable release, PR #265641.
I think hydra failure is unrelated, it only uses `libressl.nc` (which built).
The kernel module thing seems completely unrelated.

Result of `nixpkgs-review pr 265633` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- hydra_unstable
- linuxKernel.packages.linux_testing_bcachefs.prl-tools
- opensmtpd

  61 packages built:

- acme-client
- catgirl
- citra-canary
- citra-nightly
- compactor
- disnix
- disnixos
- dydisnix
- dysnomia
- geomyidae
- gmid
- kamid
- libressl
- libressl.bin
- libressl.dev
- libressl.man
- netcat (libressl.nc ,netcat.bin ,netcat.dev ,netcat.man ,netcat.nc)
- libressl_3_7
- libressl_3_7.bin
- libressl_3_7.dev
- libressl_3_7.man
- libressl_3_7.nc
- linuxKernel.packages.linux_4_19.prl-tools
- linuxKernel.packages.linux_4_19_hardened.prl-tools
- linuxKernel.packages.linux_5_10.prl-tools
- linuxKernel.packages.linux_5_10_hardened.prl-tools
- linuxKernel.packages.linux_5_15.prl-tools
- linuxKernel.packages.linux_5_15_hardened.prl-tools
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_5_4_hardened.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxKernel.packages.linux_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_5.prl-tools
- linuxKernel.packages.linux_6_5_hardened.prl-tools
- linuxKernel.packages.linux_6_6.prl-tools
- linuxKernel.packages.linux_latest_libre.prl-tools
- linuxKernel.packages.linux_libre.prl-tools
- linuxKernel.packages.linux_lqx.prl-tools
- linuxKernel.packages.linux_xanmod.prl-tools
- linuxKernel.packages.linux_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_stable.prl-tools)
- linuxKernel.packages.linux_zen.prl-tools
- mydumper
- mydumper.doc
- mydumper.man
- notemap
- openntpd (openntpd_nixos)
- pounce
- python310Packages.mirakuru
- python310Packages.mirakuru.dist
- python310Packages.pytest-postgresql
- python310Packages.pytest-postgresql.dist
- python311Packages.mirakuru
- python311Packages.mirakuru.dist
- python311Packages.pytest-postgresql
- python311Packages.pytest-postgresql.dist
- restream
- sacc
- telescope
- tinystatus
- twa
- waynergy
