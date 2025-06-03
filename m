From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.mwprocapture: 1.3.0.4390 -> 1.3.4418
Date: Tue, 03 Jun 2025 13:29:16 +0000
Message-ID: <404390.c2935244414@nixpkgs.nixlore.dev>
In-Reply-To: <404390@nixpkgs.nixlore.dev>
References: <404390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404390#issuecomment-2935244414
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a regression when building on Linux 6.15. Magewell doesn't have an updated driver yet.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `499c79c2fc112976100d396c2f1a28f45e3396bb`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.mwprocapture

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_6_15.mwprocapture
- linuxKernel.packages.linux_latest_libre.mwprocapture

  :white_check_mark: 21 packages built:

- linuxKernel.packages.linux_5_10.mwprocapture
- linuxKernel.packages.linux_5_10_hardened.mwprocapture
- linuxKernel.packages.linux_5_15.mwprocapture
- linuxKernel.packages.linux_5_15_hardened.mwprocapture
- linuxKernel.packages.linux_5_4.mwprocapture
- linuxKernel.packages.linux_6_1.mwprocapture
- linuxKernel.packages.linux_6_12.mwprocapture
- linuxKernel.packages.linux_hardened.mwprocapture (linuxKernel.packages.linux_6_12_hardened.mwprocapture)
- linuxKernel.packages.linux_6_13.mwprocapture
- linuxKernel.packages.linux_6_13_hardened.mwprocapture
- linuxKernel.packages.linux_6_14.mwprocapture
- linuxKernel.packages.linux_6_14_hardened.mwprocapture
- linuxKernel.packages.linux_6_1_hardened.mwprocapture
- linuxKernel.packages.linux_6_6.mwprocapture
- linuxKernel.packages.linux_6_6_hardened.mwprocapture
- linuxKernel.packages.linux_ham.mwprocapture
- linuxKernel.packages.linux_libre.mwprocapture
- linuxKernel.packages.linux_lqx.mwprocapture
- linuxKernel.packages.linux_xanmod.mwprocapture
- linuxKernel.packages.linux_xanmod_latest.mwprocapture (linuxKernel.packages.linux_xanmod_stable.mwprocapture)
- linuxKernel.packages.linux_zen.mwprocapture
