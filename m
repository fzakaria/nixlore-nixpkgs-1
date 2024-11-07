From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Virtualbox: 7.0.22 -> 7.1.4 (Qt6 support)
Date: Thu, 07 Nov 2024 10:01:58 +0000
Message-ID: <353857.c2461806020@nixpkgs.nixlore.dev>
In-Reply-To: <353857@nixpkgs.nixlore.dev>
References: <353857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353857#issuecomment-2461806020
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_5_4_hardened.virtualboxGuestAdditions

  1 package failed to build:

- virtualboxKvm

  41 packages built:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxPackages_5_10_hardened.virtualbox (linuxKernel.packages.linux_5_10_hardened.virtualbox)
- linuxPackages_5_10_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxPackages_5_15_hardened.virtualbox (linuxKernel.packages.linux_5_15_hardened.virtualbox)
- linuxPackages_5_15_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_11.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_11.virtualboxGuestAdditions)
- linuxPackages_6_1_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
- linuxPackages_6_1_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_6.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_6.virtualboxGuestAdditions)
- linuxPackages_hardened.virtualbox (linuxPackages_6_6_hardened.virtualbox)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_6_6_hardened.virtualboxGuestAdditions)
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- linuxPackages-libre.virtualbox (linuxKernel.packages.linux_libre.virtualbox)
- linuxPackages-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_libre.virtualboxGuestAdditions)
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_lqx.virtualboxGuestAdditions (linuxKernel.packages.linux_lqx.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox ,linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions ,linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualbox.modsrc
- virtualboxExtpack
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
