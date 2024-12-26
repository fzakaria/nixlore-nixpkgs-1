From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-24.11] fix linuxPackages_latest.ipu6-drivers build
Date: Thu, 26 Dec 2024 19:42:10 +0000
Message-ID: <368326.c2563054360@nixpkgs.nixlore.dev>
In-Reply-To: <368326@nixpkgs.nixlore.dev>
References: <368326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368326#issuecomment-2563054360
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 368326` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.ipu6-drivers
- linuxKernel.packages.linux_5_10_hardened.ipu6-drivers
- linuxKernel.packages.linux_5_15.ipu6-drivers
- linuxKernel.packages.linux_5_15_hardened.ipu6-drivers
- linuxKernel.packages.linux_5_4.ipu6-drivers
- linuxKernel.packages.linux_5_4_hardened.ipu6-drivers
- linuxKernel.packages.linux_6_1.ipu6-drivers
- linuxKernel.packages.linux_6_1_hardened.ipu6-drivers
- linuxKernel.packages.linux_6_6.ipu6-drivers
- linuxKernel.packages.linux_6_6_hardened.ipu6-drivers
- linuxKernel.packages.linux_hardened.ipu6-drivers
- linuxKernel.packages.linux_libre.ipu6-drivers
- linuxKernel.packages.linux_xanmod.ipu6-drivers
- linuxPackages-libre.ipu6-drivers
- linuxPackages.ipu6-drivers
- linuxPackages_5_10_hardened.ipu6-drivers
- linuxPackages_5_15_hardened.ipu6-drivers
- linuxPackages_5_4_hardened.ipu6-drivers
- linuxPackages_6_1_hardened.ipu6-drivers
- linuxPackages_6_6_hardened.ipu6-drivers
- linuxPackages_hardened.ipu6-drivers
- linuxPackages_xanmod.ipu6-drivers

  8 packages built:

- linuxKernel.packages.linux_6_11.ipu6-drivers
- linuxPackages_6_11_hardened.ipu6-drivers (linuxKernel.packages.linux_6_11_hardened.ipu6-drivers)
- linuxPackages_latest.ipu6-drivers (linuxKernel.packages.linux_6_12.ipu6-drivers)
- linuxPackages_6_12_hardened.ipu6-drivers (linuxKernel.packages.linux_6_12_hardened.ipu6-drivers)
- linuxPackages_latest-libre.ipu6-drivers (linuxKernel.packages.linux_latest_libre.ipu6-drivers)
- linuxPackages_lqx.ipu6-drivers (linuxKernel.packages.linux_lqx.ipu6-drivers)
- linuxPackages_xanmod_latest.ipu6-drivers (linuxKernel.packages.linux_xanmod_latest.ipu6-drivers ,linuxPackages_xanmod_stable.ipu6-drivers)
- linuxPackages_zen.ipu6-drivers (linuxKernel.packages.linux_zen.ipu6-drivers)
