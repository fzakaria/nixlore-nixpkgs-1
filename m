From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.packages.new-lg4ff: 0-unstable-2024-11-25 -> 0.5.0
Date: Wed, 28 May 2025 21:43:25 +0000
Message-ID: <411809.r2876513685@nixpkgs.nixlore.dev>
In-Reply-To: <411809@nixpkgs.nixlore.dev>
References: <411809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411809#pullrequestreview-2876513685
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411809`
Commit: `fc0f3f0fb6355473198e4735de6e5899a3d5c125`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 23 packages built:

- linuxKernel.packages.linux_5_10.new-lg4ff
- linuxPackages_5_10_hardened.new-lg4ff (linuxKernel.packages.linux_5_10_hardened.new-lg4ff)
- linuxKernel.packages.linux_5_15.new-lg4ff
- linuxPackages_5_15_hardened.new-lg4ff (linuxKernel.packages.linux_5_15_hardened.new-lg4ff)
- linuxKernel.packages.linux_5_4.new-lg4ff
- linuxKernel.packages.linux_6_1.new-lg4ff
- linuxPackages.new-lg4ff (linuxKernel.packages.linux_6_12.new-lg4ff)
- linuxPackages_hardened.new-lg4ff (linuxPackages_6_12_hardened.new-lg4ff)
- linuxKernel.packages.linux_6_13.new-lg4ff
- linuxPackages_6_13_hardened.new-lg4ff (linuxKernel.packages.linux_6_13_hardened.new-lg4ff)
- linuxKernel.packages.linux_6_14.new-lg4ff
- linuxPackages_6_14_hardened.new-lg4ff (linuxKernel.packages.linux_6_14_hardened.new-lg4ff)
- linuxPackages_latest.new-lg4ff (linuxKernel.packages.linux_6_15.new-lg4ff)
- linuxPackages_6_1_hardened.new-lg4ff (linuxKernel.packages.linux_6_1_hardened.new-lg4ff)
- linuxKernel.packages.linux_6_6.new-lg4ff
- linuxPackages_6_6_hardened.new-lg4ff (linuxKernel.packages.linux_6_6_hardened.new-lg4ff)
- linuxPackages_ham.new-lg4ff (linuxKernel.packages.linux_ham.new-lg4ff)
- linuxPackages_latest-libre.new-lg4ff (linuxKernel.packages.linux_latest_libre.new-lg4ff)
- linuxPackages-libre.new-lg4ff (linuxKernel.packages.linux_libre.new-lg4ff)
- linuxPackages_lqx.new-lg4ff (linuxKernel.packages.linux_lqx.new-lg4ff)
- linuxPackages_xanmod.new-lg4ff (linuxKernel.packages.linux_xanmod.new-lg4ff)
- linuxPackages_xanmod_latest.new-lg4ff (linuxKernel.packages.linux_xanmod_latest.new-lg4ff, linuxPackages_xanmod_stable.new-lg4ff)
- linuxPackages_zen.new-lg4ff (linuxKernel.packages.linux_zen.new-lg4ff)

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
