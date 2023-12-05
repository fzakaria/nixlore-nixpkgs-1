From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use the maintainer type in checkMeta
Date: Tue, 05 Dec 2023 15:52:50 +0000
Message-ID: <272290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272290
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/70475eb9dd8e0a3b7138cf829f96cb404fa1d94b/pkgs/stdenv/generic/check-meta.nix#L310

checkMeta currently uses  `listOf (attrsOf anything)` for `maintainers` leading to issues like

https://github.com/NixOS/nixpkgs/pull/272199

There is a [todo](https://github.com/NixOS/nixpkgs/blob/70475eb9dd8e0a3b7138cf829f96cb404fa1d94b/pkgs/stdenv/generic/check-meta.nix#L310) `use the maintainer type from lib/tests/maintainer-module.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272290
