From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.8.3 -> 3.8.4 (to fix expired certificate in tests)
Date: Tue, 02 Apr 2024 08:35:15 +0000
Message-ID: <300792.c2031401251@nixpkgs.nixlore.dev>
In-Reply-To: <300792@nixpkgs.nixlore.dev>
References: <300792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300792#issuecomment-2031401251
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300792` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  7 packages failed to build:

- linuxPackages_4_19_hardened.prl-tools (linuxKernel.packages.linux_4_19_hardened.prl-tools)
- linuxPackages_5_4_hardened.prl-tools (linuxKernel.packages.linux_5_4_hardened.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- python311Packages.mirakuru
- python311Packages.mirakuru.dist
- python311Packages.pytest-postgresql
- python311Packages.pytest-postgresql.dist

  51 packages built:

- acme-client
- catgirl
- compactor
- disnix
- disnixos
- dydisnix
- dysnomia
- geomyidae
- gmid
- hydra_unstable
- kamid
- libressl (libressl_3_8)
- libressl.bin (libressl_3_8.bin)
- libressl.dev (libressl_3_8.dev)
- libressl.man (libressl_3_8.man)
- netcat (libressl.nc ,netcat.bin ,netcat.dev ,netcat.man ,netcat.nc)
- linuxKernel.packages.linux_4_19.prl-tools
- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_6.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_6_hardened.prl-tools)
- linuxKernel.packages.linux_6_7.prl-tools
- linuxPackages_6_7_hardened.prl-tools (linuxKernel.packages.linux_6_7_hardened.prl-tools)
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_8.prl-tools)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools ,linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- litterbox
- mydumper
- mydumper.doc
- mydumper.man
- notemap
- openntpd (openntpd_nixos)
- opensmtpd
- pounce
- restream
- sacc
- telescope
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example
- tests.trivial-builders.references
- tinystatus
- twa
- waynergy
