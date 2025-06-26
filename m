From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: 0.34.0 -> 0.35.0
Date: Thu, 26 Jun 2025 01:34:20 +0000
Message-ID: <412393.r2960161520@nixpkgs.nixlore.dev>
In-Reply-To: <412393@nixpkgs.nixlore.dev>
References: <412393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412393#pullrequestreview-2960161520
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412393 --package bcc.passthru.tests`
Commit: `b21fcdd5d88c6653421f5bd37f294598f6c8ad30`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bcc.passthru.tests.bpf

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 412393`
Commit: `b21fcdd5d88c6653421f5bd37f294598f6c8ad30`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 11 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_10_hardened.bcc, linuxKer
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_10_hardened.bcc.m
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_10_hardened.bpf
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_10_hard
- ebpf-usb
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- python312Packages.bcc
- python312Packages.bcc.man
- sockdump
- system76-scheduler

Reviewed-by: ryan4yin <ryan4yin@users.noreply.github.com>
