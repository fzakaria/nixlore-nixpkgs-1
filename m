From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: fix evaluation of configuration-ghc-9.8.x.nix
Date: Sun, 17 Mar 2024 10:13:08 +0000
Message-ID: <296606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296606
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-lib-parser and ghc-lib-parser-ex have new versions that replaced the ones we used previously.

EDIT(@ncfavier): https://github.com/NixOS/nixpkgs/pull/296524

---
GitHub: https://github.com/NixOS/nixpkgs/pull/296606
base-commit: 54379021e99027eed2e204d880bd6088652388d8
