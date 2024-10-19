From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.12.3->2.13.0
Date: Sat, 19 Oct 2024 13:17:52 +0000
Message-ID: <348471.r2379431574@nixpkgs.nixlore.dev>
In-Reply-To: <348471@nixpkgs.nixlore.dev>
References: <348471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348471#pullrequestreview-2379431574
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream changes reviewed, don't have means to test though, I'd trust aws releng on this one.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348471`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.ena
- linuxPackages_5_4_hardened.ena

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.ena
- linuxPackages_5_10_hardened.ena (linuxKernel.packages.linux_5_10_hardened.ena)
- linuxKernel.packages.linux_5_15.ena
- linuxPackages_5_15_hardened.ena (linuxKernel.packages.linux_5_15_hardened.ena)
- linuxKernel.packages.linux_5_4.ena
- linuxKernel.packages.linux_6_1.ena
- linuxKernel.packages.linux_6_10.ena
- linuxPackages_latest.ena (linuxKernel.packages.linux_6_11.ena)
- linuxPackages_6_1_hardened.ena (linuxKernel.packages.linux_6_1_hardened.ena)
- linuxPackages.ena (linuxKernel.packages.linux_6_6.ena)
- linuxPackages_hardened.ena (linuxPackages_6_6_hardened.ena)
- linuxPackages_latest-libre.ena (linuxKernel.packages.linux_latest_libre.ena)
- linuxPackages-libre.ena (linuxKernel.packages.linux_libre.ena)
- linuxPackages_lqx.ena (linuxKernel.packages.linux_lqx.ena)
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod_latest.ena (linuxKernel.packages.linux_xanmod_latest.ena ,linuxPackages_xanmod_stable.ena)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
