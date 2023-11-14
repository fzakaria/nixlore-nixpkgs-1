From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] virtualbox: 7.0.10 -> 7.0.12
Date: Tue, 14 Nov 2023 15:07:09 +0000
Message-ID: <267457.c1810415014@nixpkgs.nixlore.dev>
In-Reply-To: <267457@nixpkgs.nixlore.dev>
References: <267457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267457#issuecomment-1810415014
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 267457` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- linuxKernel.packages.linux_testing_bcachefs.virtualbox
- linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions

  51 packages built:

- linuxKernel.packages.linux_4_14.virtualbox
- linuxKernel.packages.linux_4_14.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_14_hardened.virtualbox
- linuxKernel.packages.linux_4_14_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_19.virtualbox
- linuxKernel.packages.linux_4_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_19_hardened.virtualbox
- linuxKernel.packages.linux_4_19_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4.virtualbox
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4_hardened.virtualbox
- linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_1_hardened.virtualbox)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_5.virtualbox
- linuxKernel.packages.linux_6_5.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_5_hardened.virtualbox
- linuxKernel.packages.linux_6_5_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_latest_libre.virtualbox
- linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions
- linuxKernel.packages.linux_libre.virtualbox
- linuxKernel.packages.linux_libre.virtualboxGuestAdditions
- linuxKernel.packages.linux_lqx.virtualbox
- linuxKernel.packages.linux_lqx.virtualboxGuestAdditions
- linuxKernel.packages.linux_xanmod.virtualbox
- linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions
- linuxKernel.packages.linux_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_stable.virtualboxGuestAdditions)
- linuxKernel.packages.linux_zen.virtualbox
- linuxKernel.packages.linux_zen.virtualboxGuestAdditions
- virtualbox
- virtualbox.modsrc
- virtualboxExtpack
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
