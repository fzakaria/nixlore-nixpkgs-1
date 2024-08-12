From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libs3: fix cross compilation, pkgs/by-name migration
Date: Mon, 12 Aug 2024 20:43:05 +0000
Message-ID: <334233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334233
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libs3: fix cross compilation
- refactor:
  - migrate to pkgs/by-name
  - remove nested with
  - order derivation attributes by phases order and attrs by alphabetical order
  - minor format adaptations

Tested with:
> nix build .#pkgsCross.aarch64-multiplatform.libs3

CC @NickCao (for liking cross compilation fixes)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334233
base-commit: e2b97086fe19839ceb7f3bac470b8a744298b4a9
