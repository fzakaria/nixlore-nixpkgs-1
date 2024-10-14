From: "StridBot" <StridBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Mon, 14 Oct 2024 15:04:46 +0000
Message-ID: <348417.c2411537854@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2411537854
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 348417` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.lenovo-legion-module
- linuxKernel.packages.linux_5_10_hardened.lenovo-legion-module
- linuxKernel.packages.linux_5_4.lenovo-legion-module
- linuxKernel.packages.linux_5_4_hardened.lenovo-legion-module
- linuxPackages_5_10_hardened.lenovo-legion-module
- linuxPackages_5_4_hardened.lenovo-legion-module

  2 packages failed to build:

- lenovo-legion
- lenovo-legion.dist

  14 packages built:

- linuxKernel.packages.linux_5_15.lenovo-legion-module
- linuxPackages_5_15_hardened.lenovo-legion-module (linuxKernel.packages.linux_5_15_hardened.lenovo-legion-module)
- linuxKernel.packages.linux_6_1.lenovo-legion-module
- linuxKernel.packages.linux_6_10.lenovo-legion-module
- linuxPackages_latest.lenovo-legion-module (linuxKernel.packages.linux_6_11.lenovo-legion-module)
- linuxPackages_6_1_hardened.lenovo-legion-module (linuxKernel.packages.linux_6_1_hardened.lenovo-legion-module)
- linuxPackages.lenovo-legion-module (linuxKernel.packages.linux_6_6.lenovo-legion-module)
- linuxPackages_hardened.lenovo-legion-module (linuxPackages_6_6_hardened.lenovo-legion-module)
- linuxPackages_latest-libre.lenovo-legion-module (linuxKernel.packages.linux_latest_libre.lenovo-legion-module)
- linuxPackages-libre.lenovo-legion-module (linuxKernel.packages.linux_libre.lenovo-legion-module)
- linuxPackages_lqx.lenovo-legion-module (linuxKernel.packages.linux_lqx.lenovo-legion-module)
- linuxPackages_xanmod.lenovo-legion-module (linuxKernel.packages.linux_xanmod.lenovo-legion-module)
- linuxPackages_xanmod_latest.lenovo-legion-module (linuxKernel.packages.linux_xanmod_latest.lenovo-legion-module ,linuxPackages_xanmod_stable.lenovo-legion-module)
- linuxPackages_zen.lenovo-legion-module (linuxKernel.packages.linux_zen.lenovo-legion-module)
