From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] looking-glass-client: B7-rc1 -> B7
Date: Thu, 06 Mar 2025 15:37:02 +0000
Message-ID: <387491.c2704203582@nixpkgs.nixlore.dev>
In-Reply-To: <387491@nixpkgs.nixlore.dev>
References: <387491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387491#issuecomment-2704203582
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 387491`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.kvmfr
- linuxPackages_5_4_hardened.kvmfr

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.kvmfr (linuxKernel.packages.linux_latest_libre.kvmfr)
- linuxPackages-libre.kvmfr (linuxKernel.packages.linux_libre.kvmfr)

  :white_check_mark: 21 packages built:

- linuxKernel.packages.linux_5_10.kvmfr
- linuxPackages_5_10_hardened.kvmfr (linuxKernel.packages.linux_5_10_hardened.kvmfr)
- linuxKernel.packages.linux_5_15.kvmfr
- linuxPackages_5_15_hardened.kvmfr (linuxKernel.packages.linux_5_15_hardened.kvmfr)
- linuxKernel.packages.linux_5_4.kvmfr
- linuxKernel.packages.linux_6_1.kvmfr
- linuxKernel.packages.linux_6_11.kvmfr
- linuxPackages_6_11_hardened.kvmfr (linuxKernel.packages.linux_6_11_hardened.kvmfr)
- linuxPackages.kvmfr (linuxKernel.packages.linux_6_12.kvmfr)
- linuxPackages_hardened.kvmfr (linuxPackages_6_12_hardened.kvmfr)
- linuxPackages_latest.kvmfr (linuxKernel.packages.linux_6_13.kvmfr)
- linuxPackages_6_13_hardened.kvmfr (linuxKernel.packages.linux_6_13_hardened.kvmfr)
- linuxPackages_6_1_hardened.kvmfr (linuxKernel.packages.linux_6_1_hardened.kvmfr)
- linuxKernel.packages.linux_6_6.kvmfr
- linuxPackages_6_6_hardened.kvmfr (linuxKernel.packages.linux_6_6_hardened.kvmfr)
- linuxPackages_lqx.kvmfr (linuxKernel.packages.linux_lqx.kvmfr)
- linuxPackages_xanmod.kvmfr (linuxKernel.packages.linux_xanmod.kvmfr)
- linuxPackages_xanmod_latest.kvmfr (linuxKernel.packages.linux_xanmod_latest.kvmfr, linuxPackages_xanmod_stable.kvmfr)
- linuxPackages_zen.kvmfr (linuxKernel.packages.linux_zen.kvmfr)
- looking-glass-client
- obs-studio-plugins.looking-glass-obs

linux-libre is broken on master too
