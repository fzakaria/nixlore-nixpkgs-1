From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Tue, 15 Jul 2025 05:16:37 +0000
Message-ID: <371092.c3071996866@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-3071996866
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371092 --package pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash --package pkgsCross.x86_64-linux-mlibc.bash --package pkgsCross.aarch64-linux-mlibc.bash --package pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash --package pkgsCross.riscv64-linux-mlibc.bash --package pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash --package pkgsCross.loongarch64-linux-mlibc.bash --package pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash`
Commit: `c6abae6de2eedc2983f20c85947880605f0d3bf5`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- pkgsCross.loongarch64-linux-mlibc.bash
- pkgsCross.loongarch64-linux-mlibc.bash.debug (pkgsCross.loongarch64-linux-mlibc.bash.debug.debug, pkgsCross.loongarch64-linux-mlibc.bash.debug.dev, pkgsCross.loongarch64-linux-mlibc.bash.debug.doc, pkgsCross.loongarch64-linux-mlibc.bash.debug.info, pkgsCross.loongarch64-linux-mlibc.bash.debug.man)
- pkgsCross.loongarch64-linux-mlibc.bash.dev (pkgsCross.loongarch64-linux-mlibc.bash.dev.debug, pkgsCross.loongarch64-linux-mlibc.bash.dev.dev, pkgsCross.loongarch64-linux-mlibc.bash.dev.doc, pkgsCross.loongarch64-linux-mlibc.bash.dev.info, pkgsCross.loongarch64-linux-mlibc.bash.dev.man)
- pkgsCross.loongarch64-linux-mlibc.bash.doc (pkgsCross.loongarch64-linux-mlibc.bash.doc.debug, pkgsCross.loongarch64-linux-mlibc.bash.doc.dev, pkgsCross.loongarch64-linux-mlibc.bash.doc.doc, pkgsCross.loongarch64-linux-mlibc.bash.doc.info, pkgsCross.loongarch64-linux-mlibc.bash.doc.man)
- pkgsCross.loongarch64-linux-mlibc.bash.info (pkgsCross.loongarch64-linux-mlibc.bash.info.debug, pkgsCross.loongarch64-linux-mlibc.bash.info.dev, pkgsCross.loongarch64-linux-mlibc.bash.info.doc, pkgsCross.loongarch64-linux-mlibc.bash.info.info, pkgsCross.loongarch64-linux-mlibc.bash.info.man)
- pkgsCross.loongarch64-linux-mlibc.bash.man (pkgsCross.loongarch64-linux-mlibc.bash.man.debug, pkgsCross.loongarch64-linux-mlibc.bash.man.dev, pkgsCross.loongarch64-linux-mlibc.bash.man.doc, pkgsCross.loongarch64-linux-mlibc.bash.man.info, pkgsCross.loongarch64-linux-mlibc.bash.man.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.loongarch64-linux-mlibc.pkgsStatic.bash.man.man)

  :white_check_mark: 36 packages built:

- pkgsCross.aarch64-linux-mlibc.bash
- pkgsCross.aarch64-linux-mlibc.bash.debug (pkgsCross.aarch64-linux-mlibc.bash.debug.debug, pkgsCross.aarch64-linux-mlibc.bash.debug.dev, pkgsCross.aarch64-linux-mlibc.bash.debug.doc, pkgsCross.aarch64-linux-mlibc.bash.debug.info, pkgsCross.aarch64-linux-mlibc.bash.debug.man)
- pkgsCross.aarch64-linux-mlibc.bash.dev (pkgsCross.aarch64-linux-mlibc.bash.dev.debug, pkgsCross.aarch64-linux-mlibc.bash.dev.dev, pkgsCross.aarch64-linux-mlibc.bash.dev.doc, pkgsCross.aarch64-linux-mlibc.bash.dev.info, pkgsCross.aarch64-linux-mlibc.bash.dev.man)
- pkgsCross.aarch64-linux-mlibc.bash.doc (pkgsCross.aarch64-linux-mlibc.bash.doc.debug, pkgsCross.aarch64-linux-mlibc.bash.doc.dev, pkgsCross.aarch64-linux-mlibc.bash.doc.doc, pkgsCross.aarch64-linux-mlibc.bash.doc.info, pkgsCross.aarch64-linux-mlibc.bash.doc.man)
- pkgsCross.aarch64-linux-mlibc.bash.info (pkgsCross.aarch64-linux-mlibc.bash.info.debug, pkgsCross.aarch64-linux-mlibc.bash.info.dev, pkgsCross.aarch64-linux-mlibc.bash.info.doc, pkgsCross.aarch64-linux-mlibc.bash.info.info, pkgsCross.aarch64-linux-mlibc.bash.info.man)
- pkgsCross.aarch64-linux-mlibc.bash.man (pkgsCross.aarch64-linux-mlibc.bash.man.debug, pkgsCross.aarch64-linux-mlibc.bash.man.dev, pkgsCross.aarch64-linux-mlibc.bash.man.doc, pkgsCross.aarch64-linux-mlibc.bash.man.info, pkgsCross.aarch64-linux-mlibc.bash.man.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.aarch64-linux-mlibc.pkgsStatic.bash.man.man)
- pkgsCross.riscv64-linux-mlibc.bash
- pkgsCross.riscv64-linux-mlibc.bash.debug (pkgsCross.riscv64-linux-mlibc.bash.debug.debug, pkgsCross.riscv64-linux-mlibc.bash.debug.dev, pkgsCross.riscv64-linux-mlibc.bash.debug.doc, pkgsCross.riscv64-linux-mlibc.bash.debug.info, pkgsCross.riscv64-linux-mlibc.bash.debug.man)
- pkgsCross.riscv64-linux-mlibc.bash.dev (pkgsCross.riscv64-linux-mlibc.bash.dev.debug, pkgsCross.riscv64-linux-mlibc.bash.dev.dev, pkgsCross.riscv64-linux-mlibc.bash.dev.doc, pkgsCross.riscv64-linux-mlibc.bash.dev.info, pkgsCross.riscv64-linux-mlibc.bash.dev.man)
- pkgsCross.riscv64-linux-mlibc.bash.doc (pkgsCross.riscv64-linux-mlibc.bash.doc.debug, pkgsCross.riscv64-linux-mlibc.bash.doc.dev, pkgsCross.riscv64-linux-mlibc.bash.doc.doc, pkgsCross.riscv64-linux-mlibc.bash.doc.info, pkgsCross.riscv64-linux-mlibc.bash.doc.man)
- pkgsCross.riscv64-linux-mlibc.bash.info (pkgsCross.riscv64-linux-mlibc.bash.info.debug, pkgsCross.riscv64-linux-mlibc.bash.info.dev, pkgsCross.riscv64-linux-mlibc.bash.info.doc, pkgsCross.riscv64-linux-mlibc.bash.info.info, pkgsCross.riscv64-linux-mlibc.bash.info.man)
- pkgsCross.riscv64-linux-mlibc.bash.man (pkgsCross.riscv64-linux-mlibc.bash.man.debug, pkgsCross.riscv64-linux-mlibc.bash.man.dev, pkgsCross.riscv64-linux-mlibc.bash.man.doc, pkgsCross.riscv64-linux-mlibc.bash.man.info, pkgsCross.riscv64-linux-mlibc.bash.man.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.riscv64-linux-mlibc.pkgsStatic.bash.man.man)
- pkgsCross.x86_64-linux-mlibc.bash
- pkgsCross.x86_64-linux-mlibc.bash.debug (pkgsCross.x86_64-linux-mlibc.bash.debug.debug, pkgsCross.x86_64-linux-mlibc.bash.debug.dev, pkgsCross.x86_64-linux-mlibc.bash.debug.doc, pkgsCross.x86_64-linux-mlibc.bash.debug.info, pkgsCross.x86_64-linux-mlibc.bash.debug.man)
- pkgsCross.x86_64-linux-mlibc.bash.dev (pkgsCross.x86_64-linux-mlibc.bash.dev.debug, pkgsCross.x86_64-linux-mlibc.bash.dev.dev, pkgsCross.x86_64-linux-mlibc.bash.dev.doc, pkgsCross.x86_64-linux-mlibc.bash.dev.info, pkgsCross.x86_64-linux-mlibc.bash.dev.man)
- pkgsCross.x86_64-linux-mlibc.bash.doc (pkgsCross.x86_64-linux-mlibc.bash.doc.debug, pkgsCross.x86_64-linux-mlibc.bash.doc.dev, pkgsCross.x86_64-linux-mlibc.bash.doc.doc, pkgsCross.x86_64-linux-mlibc.bash.doc.info, pkgsCross.x86_64-linux-mlibc.bash.doc.man)
- pkgsCross.x86_64-linux-mlibc.bash.info (pkgsCross.x86_64-linux-mlibc.bash.info.debug, pkgsCross.x86_64-linux-mlibc.bash.info.dev, pkgsCross.x86_64-linux-mlibc.bash.info.doc, pkgsCross.x86_64-linux-mlibc.bash.info.info, pkgsCross.x86_64-linux-mlibc.bash.info.man)
- pkgsCross.x86_64-linux-mlibc.bash.man (pkgsCross.x86_64-linux-mlibc.bash.man.debug, pkgsCross.x86_64-linux-mlibc.bash.man.dev, pkgsCross.x86_64-linux-mlibc.bash.man.doc, pkgsCross.x86_64-linux-mlibc.bash.man.info, pkgsCross.x86_64-linux-mlibc.bash.man.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.debug.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.dev.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.doc.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.info.man)
- pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man (pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.debug, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.dev, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.doc, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.info, pkgsCross.x86_64-linux-mlibc.pkgsStatic.bash.man.man)
