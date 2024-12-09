From: "Libadoxon" <Libadoxon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NSIS: Add `zlib-amd64-unicode` stub
Date: Mon, 09 Dec 2024 12:39:33 +0000
Message-ID: <363555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363555
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm currently trying to build an installer with `makensis` but it fails with: `Error: Unable to set target architecture (adequate stub not found?)`. When running the same command on `Ubuntu` everything works perfectly, looking into `/usr/share/nsis/Stubs/` shows that `zlib-amd64-unicode` is present while it isn't under `NixOs`. Is there are reason for this?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1-zen1, NixOS, 25.05 (Warbler), 25.05.20241205.d0797a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.2`
 - nixpkgs: `/nix/store/nr5nl3zwzl02x3rnikjbry3s5xy7bm1d-source`

 Pinging maintainer @pedropombeiro

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363555
