From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualboxKvm: init
Date: Fri, 01 Mar 2024 12:07:43 +0000
Message-ID: <288579.c1973073640@nixpkgs.nixlore.dev>
In-Reply-To: <288579@nixpkgs.nixlore.dev>
References: <288579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288579#issuecomment-1973073640
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good for me too!

2 packages blacklisted:
- nixos-install-tools
- tests.nixos-functions.nixos-test

29 packages built:
- linuxKernel.packages.linux_4_19.virtualbox
- linuxPackages_4_19_hardened.virtualbox
- linuxKernel.packages.linux_5_10.virtualbox
- linuxPackages_5_10_hardened.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxPackages_5_15_hardened.virtualbox
- linuxKernel.packages.linux_5_4.virtualbox
- linuxPackages_5_4_hardened.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages_6_1_hardened.virtualbox
- linuxPackages.virtualbox
- linuxPackages_hardened.virtualbox
- linuxPackages_latest.virtualbox
- linuxPackages_6_7_hardened.virtualbox
- linuxPackages_latest-libre.virtualbox
- linuxPackages-libre.virtualbox
- linuxPackages_lqx.virtualbox
- linuxPackages_xanmod.virtualbox
- linuxPackages_xanmod_latest.virtualbox
- linuxPackages_zen.virtualbox
- virtualbox
- virtualbox.modsrc
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
