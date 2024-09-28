From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc/stdenv/cross-compilation: Add 'Using `-static` outside a `isStatic` platform'
Date: Sat, 28 Sep 2024 01:45:27 +0000
Message-ID: <344985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344985
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue often comes up when builds use `-static` in their own build
system

This may not be the correct location for this as it's not strictly a
cross issue, but it's the best one I can think of

Inspired by someone wanting to build a `riscv-busybox-initramfs` and just
adding `pkgsCross.riscv32.stdenv.cc` to `nativeBuildInputs`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344985
base-commit: bd95a9ab27e843d42e6bc6b6bebf5587b460b6e8
