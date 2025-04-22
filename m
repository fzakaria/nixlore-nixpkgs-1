From: "muellerbernd" <muellerbernd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 7.1.6a -> 7.1.8
Date: Tue, 22 Apr 2025 13:26:26 +0000
Message-ID: <400278.c2821329896@nixpkgs.nixlore.dev>
In-Reply-To: <400278@nixpkgs.nixlore.dev>
References: <400278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400278#issuecomment-2821329896
X-GitHub-Login: muellerbernd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 400278`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions
- linuxPackages_5_4_hardened.virtualbox
- linuxPackages_5_4_hardened.virtualboxGuestAdditions

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxPackages_latest-libre.virtualbox (linuxKernel.packages.linux_latest_libre.virtualbox)
- linuxPackages_latest-libre.virtualboxGuestAdditions (linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions)
- virtualboxKvm

  :white_check_mark: 47 packages built:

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
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_12.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_12.virtualboxGuestAdditions)
- linuxPackages_hardened.virtualbox (linuxPackages_6_12_hardened.virtualbox)
- linuxPackages_hardened.virtualboxGuestAdditions (linuxPackages_6_12_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_13.virtualbox
- linuxKernel.packages.linux_6_13.virtualboxGuestAdditions
- linuxPackages_6_13_hardened.virtualbox (linuxKernel.packages.linux_6_13_hardened.virtualbox)
- linuxPackages_6_13_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_13_hardened.virtualboxGuestAdditions)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_14.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_6_14.virtualboxGuestAdditions)
- linuxPackages_6_1_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
- linuxPackages_6_1_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_6_6_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxPackages_6_6_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_6_hardened.virtualboxGuestAdditions)
- linuxPackages_ham.virtualbox (linuxKernel.packages.linux_ham.virtualbox)
- linuxPackages_ham.virtualboxGuestAdditions (linuxKernel.packages.linux_ham.virtualboxGuestAdditions)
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
