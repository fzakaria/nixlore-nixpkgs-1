From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.linux
Date: Sat, 22 Jun 2024 05:07:14 +0000
Message-ID: <321667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321667
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsLLVM.linux`

### Build log

*Note*: error message is not present and could not be found even with scrolling for several hundred lines.
```
linux>   BTF [M] net/vmw_vsock/vmw_vsock_virtio_transport.ko
linux>   LD [M]  net/vmw_vsock/vsock_loopback.ko
linux>   BTF [M] net/vmw_vsock/vmw_vsock_virtio_transport_common.ko
linux>   BTF [M] net/vmw_vsock/hv_sock.ko
linux>   LD [M]  net/nsh/nsh.ko
linux>   LD [M]  net/hsr/hsr.ko
linux>   BTF [M] net/vmw_vsock/vsock_loopback.ko
linux>   LD [M]  net/qrtr/qrtr.ko
linux>   LD [M]  net/qrtr/qrtr-smd.ko
linux>   LD [M]  net/qrtr/qrtr-tun.ko
linux>   LD [M]  net/qrtr/qrtr-mhi.ko
linux>   BTF [M] net/nsh/nsh.ko
linux>   LD [M]  virt/lib/irqbypass.ko
linux>   BTF [M] net/hsr/hsr.ko
linux>   BTF [M] net/qrtr/qrtr.ko
linux>   BTF [M] net/qrtr/qrtr-smd.ko
linux>   BTF [M] net/qrtr/qrtr-tun.ko
linux>   BTF [M] net/qrtr/qrtr-mhi.ko
linux>   BTF [M] virt/lib/irqbypass.ko
linux> make: *** [../Makefile:234: __sub-make] Error 2
```
### Additional context

Builds on aarch6-linux, x86_64-linux fails.

### Notify maintainers

@TredwellGit
@Ma27
@NeQuissimus
@alyssais
@thoughtpolice

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"expidus, nixos-22.11"`
 - channels(ross): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321667
