From: "dixslyf" <dixslyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ddcci-driver: fix build with Linux >= 6.8
Date: Wed, 08 May 2024 12:16:36 +0000
Message-ID: <309948.c2100445414@nixpkgs.nixlore.dev>
In-Reply-To: <309948@nixpkgs.nixlore.dev>
References: <309948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309948#issuecomment-2100445414
X-GitHub-Login: dixslyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309948` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- linuxKernel.packages.linux_4_19.ddcci-driver
- linuxKernel.packages.linux_4_19_hardened.ddcci-driver
- linuxPackages_4_19_hardened.ddcci-driver

  17 packages built:

- linuxKernel.packages.linux_5_10.ddcci-driver
- linuxPackages_5_10_hardened.ddcci-driver (linuxKernel.packages.linux_5_10_hardened.ddcci-driver)
- linuxKernel.packages.linux_5_15.ddcci-driver
- linuxPackages_5_15_hardened.ddcci-driver (linuxKernel.packages.linux_5_15_hardened.ddcci-driver)
- linuxKernel.packages.linux_5_4.ddcci-driver
- linuxPackages_5_4_hardened.ddcci-driver (linuxKernel.packages.linux_5_4_hardened.ddcci-driver)
- linuxKernel.packages.linux_6_1.ddcci-driver
- linuxPackages_6_1_hardened.ddcci-driver (linuxKernel.packages.linux_6_1_hardened.ddcci-driver)
- linuxPackages.ddcci-driver (linuxKernel.packages.linux_6_6.ddcci-driver)
- linuxPackages_hardened.ddcci-driver (linuxPackages_6_6_hardened.ddcci-driver)
- linuxPackages_latest.ddcci-driver (linuxKernel.packages.linux_6_8.ddcci-driver)
- linuxPackages_latest-libre.ddcci-driver (linuxKernel.packages.linux_latest_libre.ddcci-driver)
- linuxPackages-libre.ddcci-driver (linuxKernel.packages.linux_libre.ddcci-driver)
- linuxPackages_lqx.ddcci-driver (linuxKernel.packages.linux_lqx.ddcci-driver)
- linuxPackages_xanmod.ddcci-driver (linuxKernel.packages.linux_xanmod.ddcci-driver)
- linuxPackages_xanmod_latest.ddcci-driver (linuxKernel.packages.linux_xanmod_latest.ddcci-driver ,linuxPackages_xanmod_stable.ddcci-driver)
- linuxPackages_zen.ddcci-driver (linuxKernel.packages.linux_zen.ddcci-driver)
