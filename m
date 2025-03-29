From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.amneziawg: 1.0.20240711 -> 1.0.20241112
Date: Sat, 29 Mar 2025 23:07:12 +0000
Message-ID: <386367.c2764280665@nixpkgs.nixlore.dev>
In-Reply-To: <386367@nixpkgs.nixlore.dev>
References: <386367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386367#issuecomment-2764280665
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 386367`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.amneziawg
- linuxKernel.packages.linux_6_11.amneziawg
- linuxKernel.packages.linux_6_11_hardened.amneziawg
- linuxPackages_5_4_hardened.amneziawg
- linuxPackages_6_11_hardened.amneziawg

  :x: 5 packages failed to build:

- linuxKernel.packages.linux_5_10.amneziawg
- linuxPackages_5_10_hardened.amneziawg (linuxKernel.packages.linux_5_10_hardened.amneziawg)
- linuxKernel.packages.linux_5_15.amneziawg
- linuxPackages_5_15_hardened.amneziawg (linuxKernel.packages.linux_5_15_hardened.amneziawg)
- linuxKernel.packages.linux_5_4.amneziawg

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_6_1.amneziawg
- linuxPackages.amneziawg (linuxKernel.packages.linux_6_12.amneziawg)
- linuxPackages_hardened.amneziawg (linuxPackages_6_12_hardened.amneziawg)
- linuxKernel.packages.linux_6_13.amneziawg
- linuxPackages_6_1_hardened.amneziawg (linuxKernel.packages.linux_6_1_hardened.amneziawg)
- linuxKernel.packages.linux_6_6.amneziawg
- linuxPackages_6_6_hardened.amneziawg (linuxKernel.packages.linux_6_6_hardened.amneziawg)
- linuxPackages_latest-libre.amneziawg (linuxKernel.packages.linux_latest_libre.amneziawg)
- linuxPackages-libre.amneziawg (linuxKernel.packages.linux_libre.amneziawg)
- linuxPackages_lqx.amneziawg (linuxKernel.packages.linux_lqx.amneziawg)
- linuxPackages_xanmod.amneziawg (linuxKernel.packages.linux_xanmod.amneziawg)
- linuxPackages_xanmod_latest.amneziawg (linuxKernel.packages.linux_xanmod_latest.amneziawg, linuxPackages_xanmod_stable.amneziawg)
- linuxPackages_zen.amneziawg (linuxKernel.packages.linux_zen.amneziawg)
- linuxPackages_latest.amneziawg
