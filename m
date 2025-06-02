From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.23.3 -> 0.23.4
Date: Mon, 02 Jun 2025 11:42:45 +0000
Message-ID: <413113.c2930238874@nixpkgs.nixlore.dev>
In-Reply-To: <413113@nixpkgs.nixlore.dev>
References: <413113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413113#issuecomment-2930238874
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413113`
Commit: `38479681c0a9cc42ac75220d061338b7f46980c5`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_10_hardened.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_5_15_hardened.bpftrace, linuxKernel.packages.linux_5_4.bpftrace, linuxKernel.packages.linux_5_4_hardened.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_13.bpftrace, linuxKernel.packages.linux_6_13_hardened.bpftrace, linuxKernel.packages.linux_6_14.bpftrace, linuxKernel.packages.linux_6_14_hardened.bpftrace, linuxKernel.packages.linux_6_15.bpftrace, linuxKernel.packages.linux_6_1_hardened.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_6_6_hardened.bpftrace, linuxKernel.packages.linux_ham.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_latest_libre.bpftrace, linuxKernel.packages.linux_libre.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages-libre.bpftrace, linuxPackages.bpftrace, linuxPackages_5_10_hardened.bpftrace, linuxPackages_5_15_hardened.bpftrace, linuxPackages_5_4_hardened.bpftrace, linuxPackages_6_12_hardened.bpftrace, linuxPackages_6_13_hardened.bpftrace, linuxPackages_6_14_hardened.bpftrace, linuxPackages_6_1_hardened.bpftrace, linuxPackages_6_6_hardened.bpftrace, linuxPackages_ham.bpftrace, linuxPackages_hardened.bpftrace, linuxPackages_latest-libre.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_10_hardened.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_5_15_hardened.bpftrace.man, linuxKernel.packages.linux_5_4.bpftrace.man, linuxKernel.packages.linux_5_4_hardened.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_13.bpftrace.man, linuxKernel.packages.linux_6_13_hardened.bpftrace.man, linuxKernel.packages.linux_6_14.bpftrace.man, linuxKernel.packages.linux_6_14_hardened.bpftrace.man, linuxKernel.packages.linux_6_15.bpftrace.man, linuxKernel.packages.linux_6_1_hardened.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_6_6_hardened.bpftrace.man, linuxKernel.packages.linux_ham.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_latest_libre.bpftrace.man, linuxKernel.packages.linux_libre.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages-libre.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_5_10_hardened.bpftrace.man, linuxPackages_5_15_hardened.bpftrace.man, linuxPackages_5_4_hardened.bpftrace.man, linuxPackages_6_12_hardened.bpftrace.man, linuxPackages_6_13_hardened.bpftrace.man, linuxPackages_6_14_hardened.bpftrace.man, linuxPackages_6_1_hardened.bpftrace.man, linuxPackages_6_6_hardened.bpftrace.man, linuxPackages_ham.bpftrace.man, linuxPackages_hardened.bpftrace.man, linuxPackages_latest-libre.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)

Tested locally
