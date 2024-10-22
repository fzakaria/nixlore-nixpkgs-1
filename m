From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Tue, 22 Oct 2024 18:41:00 +0000
Message-ID: <349436.c2429991019@nixpkgs.nixlore.dev>
In-Reply-To: <349436@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#issuecomment-2429991019
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 349436`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4.system76-io
- linuxKernel.packages.linux_5_4_hardened.system76-io
- linuxPackages_5_4_hardened.system76-io

  :x: 2 packages failed to build:

- linuxPackages_xanmod.system76-io (linuxKernel.packages.linux_xanmod.system76-io)
- linuxPackages_xanmod_latest.system76-io (linuxKernel.packages.linux_xanmod_latest.system76-io ,linuxPackages_xanmod_stable.system76-io)

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_5_10.system76-io
- linuxPackages_5_10_hardened.system76-io (linuxKernel.packages.linux_5_10_hardened.system76-io)
- linuxKernel.packages.linux_5_15.system76-io
- linuxPackages_5_15_hardened.system76-io (linuxKernel.packages.linux_5_15_hardened.system76-io)
- linuxKernel.packages.linux_6_1.system76-io
- linuxKernel.packages.linux_6_10.system76-io
- linuxPackages_latest.system76-io (linuxKernel.packages.linux_6_11.system76-io)
- linuxPackages_6_1_hardened.system76-io (linuxKernel.packages.linux_6_1_hardened.system76-io)
- linuxPackages.system76-io (linuxKernel.packages.linux_6_6.system76-io)
- linuxPackages_hardened.system76-io (linuxPackages_6_6_hardened.system76-io)
- linuxPackages_latest-libre.system76-io (linuxKernel.packages.linux_latest_libre.system76-io)
- linuxPackages-libre.system76-io (linuxKernel.packages.linux_libre.system76-io)
- linuxPackages_lqx.system76-io (linuxKernel.packages.linux_lqx.system76-io)
- linuxPackages_zen.system76-io (linuxKernel.packages.linux_zen.system76-io)

Seems like the 2 packages that failed was a result of running out of space? So it seems safe to me to approve this :P.
