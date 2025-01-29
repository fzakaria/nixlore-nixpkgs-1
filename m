From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qc71_laptop: unstable-2023-03-02 -> 0-unstable-2025-01-07
Date: Wed, 29 Jan 2025 17:24:00 +0000
Message-ID: <371586.c2622338616@nixpkgs.nixlore.dev>
In-Reply-To: <371586@nixpkgs.nixlore.dev>
References: <371586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371586#issuecomment-2622338616
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest push was to comply with the following commits: https://github.com/NixOS/nixpkgs/commit/aa3e94fe7c5f708f21608efb8b5821db67a27ddc https://github.com/NixOS/nixpkgs/commit/5645cd22d4a4ed66449986cd96f49ebc043cb5d6

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371586`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.qc71_laptop
- linuxPackages_5_4_hardened.qc71_laptop

  :x: 1 package failed to build:

- linuxPackages_latest-libre.qc71_laptop (linuxKernel.packages.linux_latest_libre.qc71_laptop)

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_5_10.qc71_laptop
- linuxPackages_5_10_hardened.qc71_laptop (linuxKernel.packages.linux_5_10_hardened.qc71_laptop)
- linuxKernel.packages.linux_5_15.qc71_laptop
- linuxPackages_5_15_hardened.qc71_laptop (linuxKernel.packages.linux_5_15_hardened.qc71_laptop)
- linuxKernel.packages.linux_5_4.qc71_laptop
- linuxKernel.packages.linux_6_1.qc71_laptop
- linuxKernel.packages.linux_6_11.qc71_laptop
- linuxPackages_6_11_hardened.qc71_laptop (linuxKernel.packages.linux_6_11_hardened.qc71_laptop)
- linuxPackages.qc71_laptop (linuxKernel.packages.linux_6_12.qc71_laptop)
- linuxPackages_hardened.qc71_laptop (linuxPackages_6_12_hardened.qc71_laptop)
- linuxPackages_latest.qc71_laptop (linuxKernel.packages.linux_6_13.qc71_laptop)
- linuxPackages_6_1_hardened.qc71_laptop (linuxKernel.packages.linux_6_1_hardened.qc71_laptop)
- linuxKernel.packages.linux_6_6.qc71_laptop
- linuxPackages_6_6_hardened.qc71_laptop (linuxKernel.packages.linux_6_6_hardened.qc71_laptop)
- linuxPackages-libre.qc71_laptop (linuxKernel.packages.linux_libre.qc71_laptop)
- linuxPackages_lqx.qc71_laptop (linuxKernel.packages.linux_lqx.qc71_laptop)
- linuxPackages_xanmod.qc71_laptop (linuxKernel.packages.linux_xanmod.qc71_laptop)
- linuxPackages_xanmod_latest.qc71_laptop (linuxKernel.packages.linux_xanmod_latest.qc71_laptop ,linuxPackages_xanmod_stable.qc71_laptop)
- linuxPackages_zen.qc71_laptop (linuxKernel.packages.linux_zen.qc71_laptop)
