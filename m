From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] typst: add typst packages from typst universe
Date: Mon, 30 Dec 2024 02:27:13 +0000
Message-ID: <369283.patch.d976d61d9ed8@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283/commits/d976d61d9ed836ceafcb60cf2e167a13de4b23b0
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/update-typst-packages.py  |   226 +
 .../typst/typst-packages-from-universe.toml   | 19718 ++++++++++++++++
 pkgs/by-name/ty/typst/typst-packages.nix      |    52 +
 3 files changed, 19996 insertions(+)
 create mode 100755 maintainers/scripts/update-typst-packages.py
 create mode 100644 pkgs/by-name/ty/typst/typst-packages-from-universe.toml
 create mode 100644 pkgs/by-name/ty/typst/typst-packages.nix

[nixlore: this patch is 627179 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/scripts/update-typst-packages.py b/maintainers/scripts/update-typst-packages.py
diff --git a/pkgs/by-name/ty/typst/typst-packages-from-universe.toml b/pkgs/by-name/ty/typst/typst-packages-from-universe.toml
diff --git a/pkgs/by-name/ty/typst/typst-packages.nix b/pkgs/by-name/ty/typst/typst-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d976d61d9ed836ceafcb60cf2e167a13de4b23b0.patch
