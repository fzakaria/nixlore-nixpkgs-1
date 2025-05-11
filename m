From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timetrap: migrate timetrap to by-name
Date: Sun, 11 May 2025 15:43:46 +0000
Message-ID: <406189.c2869946800@nixpkgs.nixlore.dev>
In-Reply-To: <406189@nixpkgs.nixlore.dev>
References: <406189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406189#issuecomment-2869946800
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 406189`

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/14956773698

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 2 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.prl-tools
- linuxPackages_5_4_hardened.prl-tools

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.prl-tools

  :white_check_mark: 21 packages built:

- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_5_4.prl-tools
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_12_hardened.prl-tools)
- linuxKernel.packages.linux_6_13.prl-tools
- linuxPackages_6_13_hardened.prl-tools (linuxKernel.packages.linux_6_13_hardened.prl-tools)
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_14.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_6.prl-tools
- linuxPackages_6_6_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxPackages_ham.prl-tools (linuxKernel.packages.linux_ham.prl-tools)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- linuxPackages_lqx.prl-tools (linuxKernel.packages.linux_lqx.prl-tools)
- linuxPackages_xanmod.prl-tools (linuxKernel.packages.linux_xanmod.prl-tools)
- linuxPackages_xanmod_latest.prl-tools (linuxKernel.packages.linux_xanmod_latest.prl-tools, linuxPackages_xanmod_stable.prl-tools)
- linuxPackages_zen.prl-tools (linuxKernel.packages.linux_zen.prl-tools)
- timetrap

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 12 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.prl-tools
- linuxKernel.packages.linux_lqx.prl-tools
- linuxKernel.packages.linux_xanmod.prl-tools
- linuxKernel.packages.linux_xanmod_latest.prl-tools
- linuxKernel.packages.linux_xanmod_stable.prl-tools
- linuxKernel.packages.linux_zen.prl-tools
- linuxPackages_5_4_hardened.prl-tools
- linuxPackages_lqx.prl-tools
- linuxPackages_xanmod.prl-tools
- linuxPackages_xanmod_latest.prl-tools
- linuxPackages_xanmod_stable.prl-tools
- linuxPackages_zen.prl-tools

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.prl-tools

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.prl-tools
- linuxPackages_5_10_hardened.prl-tools (linuxKernel.packages.linux_5_10_hardened.prl-tools)
- linuxKernel.packages.linux_5_15.prl-tools
- linuxPackages_5_15_hardened.prl-tools (linuxKernel.packages.linux_5_15_hardened.prl-tools)
- linuxKernel.packages.linux_6_1.prl-tools
- linuxPackages.prl-tools (linuxKernel.packages.linux_6_12.prl-tools)
- linuxPackages_hardened.prl-tools (linuxPackages_6_12_hardened.prl-tools)
- linuxKernel.packages.linux_6_13.prl-tools
- linuxPackages_6_13_hardened.prl-tools (linuxKernel.packages.linux_6_13_hardened.prl-tools)
- linuxPackages_latest.prl-tools (linuxKernel.packages.linux_6_14.prl-tools)
- linuxPackages_6_1_hardened.prl-tools (linuxKernel.packages.linux_6_1_hardened.prl-tools)
- linuxKernel.packages.linux_6_6.prl-tools
- linuxPackages_6_6_hardened.prl-tools (linuxKernel.packages.linux_6_6_hardened.prl-tools)
- linuxPackages_ham.prl-tools (linuxKernel.packages.linux_ham.prl-tools)
- linuxPackages_latest-libre.prl-tools (linuxKernel.packages.linux_latest_libre.prl-tools)
- linuxPackages-libre.prl-tools (linuxKernel.packages.linux_libre.prl-tools)
- timetrap

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- timetrap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- timetrap
