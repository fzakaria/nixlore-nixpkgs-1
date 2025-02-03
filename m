From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-drivers: 4.11.3 -> 4.12.1
Date: Mon, 03 Feb 2025 23:33:00 +0000
Message-ID: <378627.c2632414345@nixpkgs.nixlore.dev>
In-Reply-To: <378627@nixpkgs.nixlore.dev>
References: <378627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378627#issuecomment-2632414345
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updating that `linuxKernel.packages.linux_latest_libre.tuxedo-drivers` builds again

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378627`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4.tuxedo-drivers
- linuxKernel.packages.linux_5_4_hardened.tuxedo-drivers
- linuxPackages_5_4_hardened.tuxedo-drivers

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.tuxedo-drivers
- linuxPackages_5_10_hardened.tuxedo-drivers (linuxKernel.packages.linux_5_10_hardened.tuxedo-drivers)

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_15.tuxedo-drivers
- linuxPackages_5_15_hardened.tuxedo-drivers (linuxKernel.packages.linux_5_15_hardened.tuxedo-drivers)
- linuxKernel.packages.linux_6_1.tuxedo-drivers
- linuxKernel.packages.linux_6_11.tuxedo-drivers
- linuxPackages_6_11_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_11_hardened.tuxedo-drivers)
- linuxPackages.tuxedo-drivers (linuxKernel.packages.linux_6_12.tuxedo-drivers)
- linuxPackages_hardened.tuxedo-drivers (linuxPackages_6_12_hardened.tuxedo-drivers)
- linuxPackages_latest.tuxedo-drivers (linuxKernel.packages.linux_6_13.tuxedo-drivers)
- linuxPackages_6_1_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_1_hardened.tuxedo-drivers)
- linuxKernel.packages.linux_6_6.tuxedo-drivers
- linuxPackages_6_6_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_6_hardened.tuxedo-drivers)
- linuxPackages_latest-libre.tuxedo-drivers (linuxKernel.packages.linux_latest_libre.tuxedo-drivers)
- linuxPackages-libre.tuxedo-drivers (linuxKernel.packages.linux_libre.tuxedo-drivers)
- linuxPackages_lqx.tuxedo-drivers (linuxKernel.packages.linux_lqx.tuxedo-drivers)
- linuxPackages_xanmod.tuxedo-drivers (linuxKernel.packages.linux_xanmod.tuxedo-drivers)
- linuxPackages_xanmod_latest.tuxedo-drivers (linuxKernel.packages.linux_xanmod_latest.tuxedo-drivers ,linuxPackages_xanmod_stable.tuxedo-drivers)
- linuxPackages_zen.tuxedo-drivers (linuxKernel.packages.linux_zen.tuxedo-drivers)
