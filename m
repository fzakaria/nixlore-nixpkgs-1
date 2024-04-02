From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl8852au: init at 70bdde2
Date: Tue, 02 Apr 2024 07:42:17 +0000
Message-ID: <279702.r1972891925@nixpkgs.nixlore.dev>
In-Reply-To: <279702@nixpkgs.nixlore.dev>
References: <279702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279702#pullrequestreview-1972891925
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 279702` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- linuxKernel.packages.linux_4_19.rtl8852au
- linuxPackages_4_19_hardened.rtl8852au (linuxKernel.packages.linux_4_19_hardened.rtl8852au)
- linuxPackages_5_10_hardened.rtl8852au (linuxKernel.packages.linux_5_10_hardened.rtl8852au)
- linuxPackages_5_15_hardened.rtl8852au (linuxKernel.packages.linux_5_15_hardened.rtl8852au)
- linuxPackages_5_4_hardened.rtl8852au (linuxKernel.packages.linux_5_4_hardened.rtl8852au)
- linuxPackages_6_1_hardened.rtl8852au (linuxKernel.packages.linux_6_1_hardened.rtl8852au)
- linuxPackages_hardened.rtl8852au (linuxPackages_6_6_hardened.rtl8852au)
- linuxPackages_6_7_hardened.rtl8852au (linuxKernel.packages.linux_6_7_hardened.rtl8852au)
- linuxPackages_latest.rtl8852au (linuxKernel.packages.linux_6_8.rtl8852au)
- linuxPackages_latest-libre.rtl8852au (linuxKernel.packages.linux_latest_libre.rtl8852au)
- linuxPackages_lqx.rtl8852au (linuxKernel.packages.linux_lqx.rtl8852au)
- linuxPackages_zen.rtl8852au (linuxKernel.packages.linux_zen.rtl8852au)

  9 packages built:

- linuxKernel.packages.linux_5_10.rtl8852au
- linuxKernel.packages.linux_5_15.rtl8852au
- linuxKernel.packages.linux_5_4.rtl8852au
- linuxKernel.packages.linux_6_1.rtl8852au
- linuxPackages.rtl8852au (linuxKernel.packages.linux_6_6.rtl8852au)
- linuxKernel.packages.linux_6_7.rtl8852au
- linuxPackages-libre.rtl8852au (linuxKernel.packages.linux_libre.rtl8852au)
- linuxPackages_xanmod.rtl8852au (linuxKernel.packages.linux_xanmod.rtl8852au)
- linuxPackages_xanmod_latest.rtl8852au (linuxKernel.packages.linux_xanmod_latest.rtl8852au ,linuxPackages_xanmod_stable.rtl8852au)
