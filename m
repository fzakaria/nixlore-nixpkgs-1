From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.vmware: fix build for 6.15
Date: Wed, 25 Jun 2025 12:26:06 +0000
Message-ID: <411885.c3004588260@nixpkgs.nixlore.dev>
In-Reply-To: <411885@nixpkgs.nixlore.dev>
References: <411885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411885#issuecomment-3004588260
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 411885`
Commit: `ed549950d6639004c4399be708c6011f123e09a7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.vmware
- linuxPackages-libre.vmware (linuxKernel.packages.linux_libre.vmware)

  :white_check_mark: 21 packages built:

- linuxPackages_5_10_hardened.vmware (linuxKernel.packages.linux_5_10_hardened.vmware)
- linuxKernel.packages.linux_5_15.vmware
- linuxPackages_5_15_hardened.vmware (linuxKernel.packages.linux_5_15_hardened.vmware)
- linuxKernel.packages.linux_5_4.vmware
- linuxKernel.packages.linux_6_1.vmware
- linuxPackages.vmware (linuxKernel.packages.linux_6_12.vmware)
- linuxPackages_hardened.vmware (linuxPackages_6_12_hardened.vmware)
- linuxKernel.packages.linux_6_13.vmware
- linuxPackages_6_13_hardened.vmware (linuxKernel.packages.linux_6_13_hardened.vmware)
- linuxKernel.packages.linux_6_14.vmware
- linuxPackages_6_14_hardened.vmware (linuxKernel.packages.linux_6_14_hardened.vmware)
- linuxPackages_latest.vmware (linuxKernel.packages.linux_6_15.vmware)
- linuxPackages_6_1_hardened.vmware (linuxKernel.packages.linux_6_1_hardened.vmware)
- linuxKernel.packages.linux_6_6.vmware
- linuxPackages_6_6_hardened.vmware (linuxKernel.packages.linux_6_6_hardened.vmware)
- linuxPackages_ham.vmware (linuxKernel.packages.linux_ham.vmware)
- linuxPackages_latest-libre.vmware (linuxKernel.packages.linux_latest_libre.vmware)
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware, linuxPackages_xanmod_stable.vmware)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
