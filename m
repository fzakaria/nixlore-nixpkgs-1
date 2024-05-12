From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: 3.9.1 -> 3.9.2
Date: Sun, 12 May 2024 17:45:17 +0000
Message-ID: <311100.c2106324658@nixpkgs.nixlore.dev>
In-Reply-To: <311100@nixpkgs.nixlore.dev>
References: <311100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311100#issuecomment-2106324658
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311100` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- linuxKernel.packages.linux_lqx.prl-tools
- linuxKernel.packages.linux_xanmod.prl-tools
- linuxKernel.packages.linux_xanmod_latest.prl-tools
- linuxKernel.packages.linux_xanmod_stable.prl-tools
- linuxKernel.packages.linux_zen.prl-tools

  4 packages failed to build:

- python311Packages.pytest-postgresql
- python311Packages.pytest-postgresql.dist
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist

  53 packages built:

- acme-client
- catgirl
- compactor
- dillo
- dillo.doc
- dillo.man
- disnix
- disnixos
- dydisnix
- dysnomia
- geomyidae
- gmid
- got
- hydra_unstable
- kamid
- libressl
- libressl.bin
- libressl.dev
- libressl.man
- netcat (libressl.nc ,netcat.bin ,netcat.dev ,netcat.man ,netcat.nc)
- linuxKernel.packages.linux_4_19.prl-tools
- linuxKernel.packages.linux_4_19_hardened.prl-tools
- linuxKernel.packages.linux_5_10.prl-tools
- linuxKernel.packages.linux_5_10_hardened.prl-tools
- linuxKernel.packages.linux_5_15.prl-tools
- linuxKernel.packages.linux_5_15_hardened.prl-tools
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_5_4_hardened.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxKernel.packages.linux_6_1_hardened.prl-tools
- linuxKernel.packages.linux_6_6.prl-tools
- linuxKernel.packages.linux_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxKernel.packages.linux_6_8.prl-tools
- linuxKernel.packages.linux_latest_libre.prl-tools
- linuxKernel.packages.linux_libre.prl-tools
- litterbox
- mydumper
- mydumper.doc
- mydumper.man
- notemap
- openntpd (openntpd_nixos)
- opensmtpd
- pounce
- python311Packages.mirakuru
- python311Packages.mirakuru.dist
- python312Packages.mirakuru
- python312Packages.mirakuru.dist
- restream
- sacc
- telescope
- tinystatus
- twa
- waynergy

pytest-postgresql failed to build prior to this PR
