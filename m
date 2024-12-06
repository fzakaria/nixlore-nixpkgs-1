From: "guskovd" <guskovd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.qemu-user package: Segmentation fault (core dumped)
Date: Fri, 06 Dec 2024 10:39:47 +0000
Message-ID: <362367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362367
X-GitHub-Login: guskovd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Host arch: arm64

To reproduce:

```bash
nix build github:NixOS/nixpkgs/nixos-unstable#pkgsStatic.qemu-user
```

then

```bash
./result/bin/qemu-x86_64
```

This does not happen with a dynamically linked `qemu-user` binary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362367
