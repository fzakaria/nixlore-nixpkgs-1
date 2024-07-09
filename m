From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] virtualbox & virtualboxGuestAdditions: 7.0.14 -> 7.0.18
Date: Tue, 09 Jul 2024 17:33:03 +0000
Message-ID: <318330.c2218291055@nixpkgs.nixlore.dev>
In-Reply-To: <318330@nixpkgs.nixlore.dev>
References: <318330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318330#issuecomment-2218291055
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318330` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  54 packages built:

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
- linuxKernel.packages.linux_6_1_hardened.virtualbox
- linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_6_hardened.virtualbox)
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_6_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_8.virtualbox
- linuxKernel.packages.linux_6_8.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_8_hardened.virtualbox
- linuxKernel.packages.linux_6_8_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_9.virtualbox
- linuxKernel.packages.linux_6_9.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_9_hardened.virtualbox
- linuxKernel.packages.linux_6_9_hardened.virtualboxGuestAdditions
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
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
