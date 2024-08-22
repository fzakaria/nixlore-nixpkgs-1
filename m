From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [nixos-24.05] zed-editor: remove package
Date: Thu, 22 Aug 2024 16:01:18 +0000
Message-ID: <336568.patch.213edbbcfed0@nixpkgs.nixlore.dev>
In-Reply-To: <336568@nixpkgs.nixlore.dev>
References: <336568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336568/commits/213edbbcfed0ec4dd671736c044e92e7dee82ac5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zed-industries/zed/issues/15757#issuecomment-2305101015
---
 .../manual/release-notes/rl-2405.section.md   |     2 +
 pkgs/by-name/ze/zed-editor/Cargo.lock         | 13166 ----------------
 pkgs/by-name/ze/zed-editor/package.nix        |   158 -
 pkgs/top-level/aliases.nix                    |     1 +
 4 files changed, 3 insertions(+), 13324 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zed-editor/Cargo.lock
 delete mode 100644 pkgs/by-name/ze/zed-editor/package.nix

[nixlore: this patch is 310986 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
diff --git a/pkgs/by-name/ze/zed-editor/Cargo.lock b/pkgs/by-name/ze/zed-editor/Cargo.lock
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/213edbbcfed0ec4dd671736c044e92e7dee82ac5.patch
