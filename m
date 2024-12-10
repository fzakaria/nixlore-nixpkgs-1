From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport release-24.05] bpftrace: 0.20.4 -> 0.21.2
Date: Tue, 10 Dec 2024 17:50:54 +0000
Message-ID: <328438.c2532452801@nixpkgs.nixlore.dev>
In-Reply-To: <328438@nixpkgs.nixlore.dev>
References: <328438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328438#issuecomment-2532452801
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 328438`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_10.bpftrace
- linuxKernel.packages.linux_6_8.bpftrace
- linuxKernel.packages.linux_6_8_hardened.bpftrace
- linuxKernel.packages.linux_6_9.bpftrace
- linuxKernel.packages.linux_6_9_hardened.bpftrace
- linuxPackages_6_8_hardened.bpftrace
- linuxPackages_6_9_hardened.bpftrace

  :white_check_mark: 2 packages built:

- bpftrace (linuxKernel.packages.linux_4_19.bpftrace ,linuxKernel.packages.linux_4_19_hardened.bpftrace ,linuxKernel.packages.linux_5_10.bpftrace ,linuxKernel.packages.linux_5_10_hardened.bpftrace ,linuxKernel.packages.linux_5_15.bpftrace ,linuxKernel.packages.linux_5_15_hardened.bpftrace ,linuxKernel.packages.linux_5_4.bpftrace ,linuxKernel.packages.linux_5_4_hardened.bpftrace ,linuxKernel.packages.linux_6_1.bpftrace ,linuxKernel.packages.linux_6_1_hardened.bpftrace ,linuxKernel.packages.linux_6_6.bpftrace ,linuxKernel.packages.linux_6_6_hardened.bpftrace ,linuxKernel.packages.linux_hardened.bpftrace ,linuxKernel.packages.linux_latest_libre.bpftrace ,linuxKernel.packages.linux_libre.bpftrace ,linuxKernel.packages.linux_lqx.bpftrace ,linuxKernel.packages.linux_xanmod.bpftrace ,linuxKernel.packages.linux_xanmod_latest.bpftrace ,linuxKernel.packages.linux_xanmod_stable.bpftrace ,linuxKernel.packages.linux_zen.bpftrace ,linuxPackages-libre.bpftrace ,linuxPackages.bpftrace ,linuxPackages_4_19_hardened.bpftrace ,linuxPackages_5_10_hardened.bpftrace ,linuxPackages_5_15_hardened.bpftrace ,linuxPackages_5_4_hardened.bpftrace ,linuxPackages_6_1_hardened.bpftrace ,linuxPackages_6_6_hardened.bpftrace ,linuxPackages_hardened.bpftrace ,linuxPackages_latest-libre.bpftrace ,linuxPackages_latest.bpftrace ,linuxPackages_lqx.bpftrace ,linuxPackages_xanmod.bpftrace ,linuxPackages_xanmod_latest.bpftrace ,linuxPackages_xanmod_stable.bpftrace ,linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_4_19.bpftrace.man ,linuxKernel.packages.linux_4_19_hardened.bpftrace.man ,linuxKernel.packages.linux_5_10.bpftrace.man ,linuxKernel.packages.linux_5_10_hardened.bpftrace.man ,linuxKernel.packages.linux_5_15.bpftrace.man ,linuxKernel.packages.linux_5_15_hardened.bpftrace.man ,linuxKernel.packages.linux_5_4.bpftrace.man ,linuxKernel.packages.linux_5_4_hardened.bpftrace.man ,linuxKernel.packages.linux_6_1.bpftrace.man ,linuxKernel.packages.linux_6_1_hardened.bpftrace.man ,linuxKernel.packages.linux_6_6.bpftrace.man ,linuxKernel.packages.linux_6_6_hardened.bpftrace.man ,linuxKernel.packages.linux_hardened.bpftrace.man ,linuxKernel.packages.linux_latest_libre.bpftrace.man ,linuxKernel.packages.linux_libre.bpftrace.man ,linuxKernel.packages.linux_lqx.bpftrace.man ,linuxKernel.packages.linux_xanmod.bpftrace.man ,linuxKernel.packages.linux_xanmod_latest.bpftrace.man ,linuxKernel.packages.linux_xanmod_stable.bpftrace.man ,linuxKernel.packages.linux_zen.bpftrace.man ,linuxPackages-libre.bpftrace.man ,linuxPackages.bpftrace.man ,linuxPackages_4_19_hardened.bpftrace.man ,linuxPackages_5_10_hardened.bpftrace.man ,linuxPackages_5_15_hardened.bpftrace.man ,linuxPackages_5_4_hardened.bpftrace.man ,linuxPackages_6_1_hardened.bpftrace.man ,linuxPackages_6_6_hardened.bpftrace.man ,linuxPackages_hardened.bpftrace.man ,linuxPackages_latest-libre.bpftrace.man ,linuxPackages_latest.bpftrace.man ,linuxPackages_lqx.bpftrace.man ,linuxPackages_xanmod.bpftrace.man ,linuxPackages_xanmod_latest.bpftrace.man ,linuxPackages_xanmod_stable.bpftrace.man ,linuxPackages_zen.bpftrace.man)
