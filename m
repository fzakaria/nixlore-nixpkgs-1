From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drop package: run-scaled
Date: Mon, 17 Mar 2025 06:18:44 +0000
Message-ID: <390578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390578
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix derivation itself only see [tree-wide updates](https://github.com/NixOS/nixpkgs/commits/nixos-24.11/pkgs/by-name/ru/run-scaled/package.nix) after inclusion. Upstream is [deprecated](https://github.com/kaueraal/run_scaled) as the script is now provided by `xpra` package. Upstream author [recommends `xpra` one](https://news.ycombinator.com/item?id=40905460) as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390578
