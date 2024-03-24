From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pymupdf
Date: Sun, 24 Mar 2024 06:56:21 +0000
Message-ID: <298551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298551
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `sudo nixos-rebuild boot` or `nix-build -A python3Packages.pymupdf` on latest nixos-unstable, commit 44d0940ea560dee511026a53f0e2e2cde489b4d4.

### Build log

```
================ 61 failed, 164 passed, 3 deselected in 55.92s =================
/nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/6kxc6hy9wsic7dpnv8kqyw95jdzn4d90-python3.11-pymupdf-1.23.26.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/isjvcl3207cyl71kdx542c2m27604vl8-mcomix-3.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v4qqnfp0da62kiw762w8cskki8x8rxcr-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/blv5jzg7bc55ih22w9rir7civpaqlw45-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x7cx4m9d8xdvmk5nfq4bam8w8yarsxha-nixos-system-strong-24.05pre601756.44d0940ea560.drv' failed to build
```

### Notify maintainers

@teto @mweinelt @lilyinstarlight

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre598982.b06025f1533a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298551
