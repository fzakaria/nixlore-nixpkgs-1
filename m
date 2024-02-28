From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.dhall-lsp-server: use latest revision from git
Date: Wed, 28 Feb 2024 06:28:16 +0000
Message-ID: <292011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292011
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into the `haskell-updates` branch, PR #279413.

It fixes the build of dhall-lsp-server by using an unreleased revision from git main branch.

cc: @dalpd @Gabriella439

See also: dhall-lang/dhall-haskell#2566

---
GitHub: https://github.com/NixOS/nixpkgs/pull/292011
base-commit: f3c1e18cf356462186d1f4007907c336822189f4
