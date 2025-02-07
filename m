From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-pidff: 0.0.12 -> 0.1.0
Date: Fri, 07 Feb 2025 02:22:01 +0000
Message-ID: <378723.r2600665889@nixpkgs.nixlore.dev>
In-Reply-To: <378723@nixpkgs.nixlore.dev>
References: <378723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378723#pullrequestreview-2600665889
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 378723`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4.universal-pidff
- linuxKernel.packages.linux_5_4_hardened.universal-pidff
- linuxPackages_5_4_hardened.universal-pidff

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_5_10.universal-pidff
- linuxPackages_5_10_hardened.universal-pidff (linuxKernel.packages.linux_5_10_hardened.universal-pidff)
- linuxKernel.packages.linux_5_15.universal-pidff
- linuxPackages_5_15_hardened.universal-pidff (linuxKernel.packages.linux_5_15_hardened.universal-pidff)
- linuxKernel.packages.linux_6_1.universal-pidff
- linuxKernel.packages.linux_6_11.universal-pidff
- linuxPackages_6_11_hardened.universal-pidff (linuxKernel.packages.linux_6_11_hardened.universal-pidff)
- linuxPackages.universal-pidff (linuxKernel.packages.linux_6_12.universal-pidff)
- linuxPackages_hardened.universal-pidff (linuxPackages_6_12_hardened.universal-pidff)
- linuxPackages_latest.universal-pidff (linuxKernel.packages.linux_6_13.universal-pidff)
- linuxPackages_6_1_hardened.universal-pidff (linuxKernel.packages.linux_6_1_hardened.universal-pidff)
- linuxKernel.packages.linux_6_6.universal-pidff
- linuxPackages_6_6_hardened.universal-pidff (linuxKernel.packages.linux_6_6_hardened.universal-pidff)
- linuxPackages_latest-libre.universal-pidff (linuxKernel.packages.linux_latest_libre.universal-pidff)
- linuxPackages-libre.universal-pidff (linuxKernel.packages.linux_libre.universal-pidff)
- linuxPackages_lqx.universal-pidff (linuxKernel.packages.linux_lqx.universal-pidff)
- linuxPackages_xanmod.universal-pidff (linuxKernel.packages.linux_xanmod.universal-pidff)
- linuxPackages_xanmod_latest.universal-pidff (linuxKernel.packages.linux_xanmod_latest.universal-pidff ,linuxPackages_xanmod_stable.universal-pidff)
- linuxPackages_zen.universal-pidff (linuxKernel.packages.linux_zen.universal-pidff)

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
