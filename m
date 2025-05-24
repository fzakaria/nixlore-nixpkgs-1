From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] vmware-workstation: 17.6.1 -> 17.6.3, switch to requireFile
Date: Sat, 24 May 2025 11:05:22 +0000
Message-ID: <409421.c2906774212@nixpkgs.nixlore.dev>
In-Reply-To: <409421@nixpkgs.nixlore.dev>
References: <409421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409421#issuecomment-2906774212
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 409421`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.vmware
- linuxPackages_5_4_hardened.vmware

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.vmware (linuxKernel.packages.linux_latest_libre.vmware)
- vmware-workstation

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_5_10.vmware
- linuxPackages_5_10_hardened.vmware (linuxKernel.packages.linux_5_10_hardened.vmware)
- linuxKernel.packages.linux_5_15.vmware
- linuxPackages_5_15_hardened.vmware (linuxKernel.packages.linux_5_15_hardened.vmware)
- linuxKernel.packages.linux_5_4.vmware
- linuxKernel.packages.linux_6_1.vmware
- linuxKernel.packages.linux_6_12.vmware
- linuxPackages_6_12_hardened.vmware (linuxKernel.packages.linux_6_12_hardened.vmware)
- linuxKernel.packages.linux_6_13.vmware
- linuxPackages_6_13_hardened.vmware (linuxKernel.packages.linux_6_13_hardened.vmware)
- linuxPackages_latest.vmware (linuxKernel.packages.linux_6_14.vmware)
- linuxPackages_6_1_hardened.vmware (linuxKernel.packages.linux_6_1_hardened.vmware)
- linuxPackages.vmware (linuxKernel.packages.linux_6_6.vmware)
- linuxPackages_hardened.vmware (linuxPackages_6_6_hardened.vmware)
- linuxPackages-libre.vmware (linuxKernel.packages.linux_libre.vmware)
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware, linuxPackages_xanmod_stable.vmware)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
