From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: bustle (rust) to replace pkgs.bustle
Date: Thu, 29 Feb 2024 00:00:35 +0000
Message-ID: <292187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292187
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freedesktop has apparently deprecated the Haskell bustle (`pkgs.bustle`) and rewritten it in Rust: <https://gitlab.gnome.org/World/bustle>. It'd be nice to package it and ideally replace `pkgs.bustle` with it since the haskell version has become difficult to keep working. (Is it a drop in replacement?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292187
