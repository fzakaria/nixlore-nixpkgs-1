From: "AshleyYakeley" <AshleyYakeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide OVMF files for secure boot
Date: Mon, 12 Feb 2024 03:10:16 +0000
Message-ID: <288184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288184
X-GitHub-Login: AshleyYakeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, neither `nixpkgs.OVMF.fd` nor `nixpkgs.OVMFFull.fd` provide OVMF code and var files that work with secure boot.

The Debian `ovmf` package provides files `OVMF_CODE_4M.secboot.fd` and `OVMF_VARS_4M.ms.fd` that work correctly, so I know they are buildable from TianoCore's source.

Pinging OVMF maintainers @adamcstephens and @RaitoBezarius.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288184
