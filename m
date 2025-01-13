From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] linuxPackages.system76: 1.0.16 -> 1.0.17
Date: Mon, 13 Jan 2025 15:01:45 +0000
Message-ID: <373236.c2587343929@nixpkgs.nixlore.dev>
In-Reply-To: <373236@nixpkgs.nixlore.dev>
References: <373236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373236#issuecomment-2587343929
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373236`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.system76
- linuxPackages_5_4_hardened.system76

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_5_10.system76
- linuxPackages_5_10_hardened.system76 (linuxKernel.packages.linux_5_10_hardened.system76)
- linuxKernel.packages.linux_5_15.system76
- linuxPackages_5_15_hardened.system76 (linuxKernel.packages.linux_5_15_hardened.system76)
- linuxKernel.packages.linux_5_4.system76
- linuxKernel.packages.linux_6_1.system76
- linuxKernel.packages.linux_6_11.system76
- linuxPackages_6_11_hardened.system76 (linuxKernel.packages.linux_6_11_hardened.system76)
- linuxPackages_latest.system76 (linuxKernel.packages.linux_6_12.system76)
- linuxPackages_6_12_hardened.system76 (linuxKernel.packages.linux_6_12_hardened.system76)
- linuxPackages_6_1_hardened.system76 (linuxKernel.packages.linux_6_1_hardened.system76)
- linuxPackages.system76 (linuxKernel.packages.linux_6_6.system76)
- linuxPackages_hardened.system76 (linuxPackages_6_6_hardened.system76)
- linuxPackages_latest-libre.system76 (linuxKernel.packages.linux_latest_libre.system76)
- linuxPackages-libre.system76 (linuxKernel.packages.linux_libre.system76)
- linuxPackages_lqx.system76 (linuxKernel.packages.linux_lqx.system76)
- linuxPackages_xanmod.system76 (linuxKernel.packages.linux_xanmod.system76)
- linuxPackages_xanmod_latest.system76 (linuxKernel.packages.linux_xanmod_latest.system76 ,linuxPackages_xanmod_stable.system76)
- linuxPackages_zen.system76 (linuxKernel.packages.linux_zen.system76)
