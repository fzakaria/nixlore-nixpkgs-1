From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.33.1 -> 0.34.1
Date: Wed, 29 Nov 2023 10:10:30 +0000
Message-ID: <270207.c1831594046@nixpkgs.nixlore.dev>
In-Reply-To: <270207@nixpkgs.nixlore.dev>
References: <270207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270207#issuecomment-1831594046
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 270207` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxPackages_4_19_hardened.sysdig (linuxKernel.packages.linux_4_19_hardened.sysdig)
- linuxPackages_5_4_hardened.sysdig (linuxKernel.packages.linux_5_4_hardened.sysdig)

  19 packages built:

- linuxKernel.packages.linux_4_19.sysdig
- linuxKernel.packages.linux_5_10.sysdig
- linuxPackages_5_10_hardened.sysdig (linuxKernel.packages.linux_5_10_hardened.sysdig)
- linuxKernel.packages.linux_5_15.sysdig
- linuxPackages_5_15_hardened.sysdig (linuxKernel.packages.linux_5_15_hardened.sysdig)
- linuxKernel.packages.linux_5_4.sysdig
- linuxPackages.sysdig (linuxKernel.packages.linux_6_1.sysdig)
- linuxPackages_hardened.sysdig (linuxPackages_6_1_hardened.sysdig)
- linuxKernel.packages.linux_6_5.sysdig
- linuxPackages_6_5_hardened.sysdig (linuxKernel.packages.linux_6_5_hardened.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_6.sysdig)
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_lqx.sysdig (linuxKernel.packages.linux_lqx.sysdig)
- linuxPackages_testing_bcachefs.sysdig (linuxKernel.packages.linux_testing_bcachefs.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig ,linuxPackages_xanmod_stable.sysdig)
- linuxPackages_zen.sysdig (linuxKernel.packages.linux_zen.sysdig)
- sysdig
