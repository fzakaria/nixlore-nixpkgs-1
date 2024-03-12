From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] virtualboxGuestAdditions: fix location of vboxclient.desktop
Date: Tue, 12 Mar 2024 18:25:33 +0000
Message-ID: <295362.c1992292143@nixpkgs.nixlore.dev>
In-Reply-To: <295362@nixpkgs.nixlore.dev>
References: <295362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295362#issuecomment-1992292143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 295362` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- linuxKernel.packages.linux_6_8.virtualboxGuestAdditions
- linuxKernel.packages.linux_latest_libre.virtualboxGuestAdditions
- linuxKernel.packages.linux_libre.virtualboxGuestAdditions
- linuxKernel.packages.linux_testing_bcachefs.virtualboxGuestAdditions

  20 packages built:

- linuxKernel.packages.linux_4_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_4_19_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_4_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_hardened.virtualboxGuestAdditions (linuxKernel.packages.linux_6_1_hardened.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_5.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_5_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_7.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_7_hardened.virtualboxGuestAdditions
- linuxKernel.packages.linux_lqx.virtualboxGuestAdditions
- linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions
- linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_stable.virtualboxGuestAdditions)
- linuxKernel.packages.linux_zen.virtualboxGuestAdditions
