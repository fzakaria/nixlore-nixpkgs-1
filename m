From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fex: add thunk libs
Date: Sun, 26 Jan 2025 01:04:03 +0000
Message-ID: <376850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376850
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need a compiler targeting x86_64, but hopefully that should be relatively easy within nixpkgs.

Resources:
- FEX wiki: https://wiki.fex-emu.com/index.php/Development:Setting_up_Thunks
- FEX ThunkLibs readme: https://github.com/FEX-Emu/FEX/blob/main/ThunkLibs/README.md
- Fedora package spec: https://src.fedoraproject.org/rpms/fex-emu/blob/rawhide/f/fex-emu.spec

Also watch out for this issue with 32-bit thunk libs: https://github.com/FEX-Emu/FEX/issues/4301

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376850
