From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bcc: 0.32.0 -> 0.33.0
Date: Sun, 19 Jan 2025 16:33:03 +0000
Message-ID: <375069.c2600933674@nixpkgs.nixlore.dev>
In-Reply-To: <375069@nixpkgs.nixlore.dev>
References: <375069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375069#issuecomment-2600933674
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375069`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 11 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc ,linuxKernel.packages.linux_5_10_hardened.bcc ,linuxKernel.packages.linux_5_15.bcc ,linuxKernel.packages.linux_5_15_hardened.bcc ,linuxKernel.packages.linux_5_4.bcc ,linuxKernel.packages.linux_5_4_hardened.bcc ,linuxKernel.packages.linux_6_1.bcc ,linuxKernel.packages.linux_6_11.bcc ,linuxKernel.packages.linux_6_11_hardened.bcc ,linuxKernel.packages.linux_6_12.bcc ,linuxKernel.packages.linux_6_12_hardened.bcc ,linuxKernel.packages.linux_6_1_hardened.bcc ,linuxKernel.packages.linux_6_6.bcc ,linuxKernel.packages.linux_6_6_hardened.bcc ,linuxKernel.packages.linux_hardened.bcc ,linuxKernel.packages.linux_latest_libre.bcc ,linuxKernel.packages.linux_libre.bcc ,linuxKernel.packages.linux_lqx.bcc ,linuxKernel.packages.linux_xanmod.bcc ,linuxKernel.packages.linux_xanmod_latest.bcc ,linuxKernel.packages.linux_xanmod_stable.bcc ,linuxKernel.packages.linux_zen.bcc ,linuxPackages-libre.bcc ,linuxPackages.bcc ,linuxPackages_5_10_hardened.bcc ,linuxPackages_5_15_hardened.bcc ,linuxPackages_5_4_hardened.bcc ,linuxPackages_6_11_hardened.bcc ,linuxPackages_6_12_hardened.bcc ,linuxPackages_6_1_hardened.bcc ,linuxPackages_6_6_hardened.bcc ,linuxPackages_hardened.bcc ,linuxPackages_latest-libre.bcc ,linuxPackages_latest.bcc ,linuxPackages_lqx.bcc ,linuxPackages_xanmod.bcc ,linuxPackages_xanmod_latest.bcc ,linuxPackages_xanmod_stable.bcc ,linuxPackages_zen.bcc ,python312Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man ,linuxKernel.packages.linux_5_10_hardened.bcc.man ,linuxKernel.packages.linux_5_15.bcc.man ,linuxKernel.packages.linux_5_15_hardened.bcc.man ,linuxKernel.packages.linux_5_4.bcc.man ,linuxKernel.packages.linux_5_4_hardened.bcc.man ,linuxKernel.packages.linux_6_1.bcc.man ,linuxKernel.packages.linux_6_11.bcc.man ,linuxKernel.packages.linux_6_11_hardened.bcc.man ,linuxKernel.packages.linux_6_12.bcc.man ,linuxKernel.packages.linux_6_12_hardened.bcc.man ,linuxKernel.packages.linux_6_1_hardened.bcc.man ,linuxKernel.packages.linux_6_6.bcc.man ,linuxKernel.packages.linux_6_6_hardened.bcc.man ,linuxKernel.packages.linux_hardened.bcc.man ,linuxKernel.packages.linux_latest_libre.bcc.man ,linuxKernel.packages.linux_libre.bcc.man ,linuxKernel.packages.linux_lqx.bcc.man ,linuxKernel.packages.linux_xanmod.bcc.man ,linuxKernel.packages.linux_xanmod_latest.bcc.man ,linuxKernel.packages.linux_xanmod_stable.bcc.man ,linuxKernel.packages.linux_zen.bcc.man ,linuxPackages-libre.bcc.man ,linuxPackages.bcc.man ,linuxPackages_5_10_hardened.bcc.man ,linuxPackages_5_15_hardened.bcc.man ,linuxPackages_5_4_hardened.bcc.man ,linuxPackages_6_11_hardened.bcc.man ,linuxPackages_6_12_hardened.bcc.man ,linuxPackages_6_1_hardened.bcc.man ,linuxPackages_6_6_hardened.bcc.man ,linuxPackages_hardened.bcc.man ,linuxPackages_latest-libre.bcc.man ,linuxPackages_latest.bcc.man ,linuxPackages_lqx.bcc.man ,linuxPackages_xanmod.bcc.man ,linuxPackages_xanmod_latest.bcc.man ,linuxPackages_xanmod_stable.bcc.man ,linuxPackages_zen.bcc.man ,python312Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace ,linuxKernel.packages.linux_5_10_hardened.bpftrace ,linuxKernel.packages.linux_5_15.bpftrace ,linuxKernel.packages.linux_5_15_hardened.bpftrace ,linuxKernel.packages.linux_5_4.bpftrace ,linuxKernel.packages.linux_5_4_hardened.bpftrace ,linuxKernel.packages.linux_6_1.bpftrace ,linuxKernel.packages.linux_6_11.bpftrace ,linuxKernel.packages.linux_6_11_hardened.bpftrace ,linuxKernel.packages.linux_6_12.bpftrace ,linuxKernel.packages.linux_6_12_hardened.bpftrace ,linuxKernel.packages.linux_6_1_hardened.bpftrace ,linuxKernel.packages.linux_6_6.bpftrace ,linuxKernel.packages.linux_6_6_hardened.bpftrace ,linuxKernel.packages.linux_hardened.bpftrace ,linuxKernel.packages.linux_latest_libre.bpftrace ,linuxKernel.packages.linux_libre.bpftrace ,linuxKernel.packages.linux_lqx.bpftrace ,linuxKernel.packages.linux_xanmod.bpftrace ,linuxKernel.packages.linux_xanmod_latest.bpftrace ,linuxKernel.packages.linux_xanmod_stable.bpftrace ,linuxKernel.packages.linux_zen.bpftrace ,linuxPackages-libre.bpftrace ,linuxPackages.bpftrace ,linuxPackages_5_10_hardened.bpftrace ,linuxPackages_5_15_hardened.bpftrace ,linuxPackages_5_4_hardened.bpftrace ,linuxPackages_6_11_hardened.bpftrace ,linuxPackages_6_12_hardened.bpftrace ,linuxPackages_6_1_hardened.bpftrace ,linuxPackages_6_6_hardened.bpftrace ,linuxPackages_hardened.bpftrace ,linuxPackages_latest-libre.bpftrace ,linuxPackages_latest.bpftrace ,linuxPackages_lqx.bpftrace ,linuxPackages_xanmod.bpftrace ,linuxPackages_xanmod_latest.bpftrace ,linuxPackages_xanmod_stable.bpftrace ,linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man ,linuxKernel.packages.linux_5_10_hardened.bpftrace.man ,linuxKernel.packages.linux_5_15.bpftrace.man ,linuxKernel.packages.linux_5_15_hardened.bpftrace.man ,linuxKernel.packages.linux_5_4.bpftrace.man ,linuxKernel.packages.linux_5_4_hardened.bpftrace.man ,linuxKernel.packages.linux_6_1.bpftrace.man ,linuxKernel.packages.linux_6_11.bpftrace.man ,linuxKernel.packages.linux_6_11_hardened.bpftrace.man ,linuxKernel.packages.linux_6_12.bpftrace.man ,linuxKernel.packages.linux_6_12_hardened.bpftrace.man ,linuxKernel.packages.linux_6_1_hardened.bpftrace.man ,linuxKernel.packages.linux_6_6.bpftrace.man ,linuxKernel.packages.linux_6_6_hardened.bpftrace.man ,linuxKernel.packages.linux_hardened.bpftrace.man ,linuxKernel.packages.linux_latest_libre.bpftrace.man ,linuxKernel.packages.linux_libre.bpftrace.man ,linuxKernel.packages.linux_lqx.bpftrace.man ,linuxKernel.packages.linux_xanmod.bpftrace.man ,linuxKernel.packages.linux_xanmod_latest.bpftrace.man ,linuxKernel.packages.linux_xanmod_stable.bpftrace.man ,linuxKernel.packages.linux_zen.bpftrace.man ,linuxPackages-libre.bpftrace.man ,linuxPackages.bpftrace.man ,linuxPackages_5_10_hardened.bpftrace.man ,linuxPackages_5_15_hardened.bpftrace.man ,linuxPackages_5_4_hardened.bpftrace.man ,linuxPackages_6_11_hardened.bpftrace.man ,linuxPackages_6_12_hardened.bpftrace.man ,linuxPackages_6_1_hardened.bpftrace.man ,linuxPackages_6_6_hardened.bpftrace.man ,linuxPackages_hardened.bpftrace.man ,linuxPackages_latest-libre.bpftrace.man ,linuxPackages_latest.bpftrace.man ,linuxPackages_lqx.bpftrace.man ,linuxPackages_xanmod.bpftrace.man ,linuxPackages_xanmod_latest.bpftrace.man ,linuxPackages_xanmod_stable.bpftrace.man ,linuxPackages_zen.bpftrace.man)
- ebpf-usb
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- python313Packages.bcc
- python313Packages.bcc.man
- sockdump
- system76-scheduler
