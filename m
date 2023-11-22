From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ue4: remove
Date: Wed, 22 Nov 2023 12:17:46 +0000
Message-ID: <269176.patch.1d545abce333@nixpkgs.nixlore.dev>
In-Reply-To: <269176@nixpkgs.nixlore.dev>
References: <269176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269176/commits/1d545abce3335b1a167e9bf4092ee778696a94f9
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/17162
has been broken for years
---
 pkgs/games/ue4/cdn-deps.nix              | 7028 ----------------------
 pkgs/games/ue4/default.nix               |   83 -
 pkgs/games/ue4/generate-expr-from-cdn.sh |   37 -
 pkgs/top-level/aliases.nix               |    1 +
 pkgs/top-level/all-packages.nix          |    2 -
 5 files changed, 1 insertion(+), 7150 deletions(-)
 delete mode 100644 pkgs/games/ue4/cdn-deps.nix
 delete mode 100644 pkgs/games/ue4/default.nix
 delete mode 100644 pkgs/games/ue4/generate-expr-from-cdn.sh

[nixlore: this patch is 483516 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/games/ue4/cdn-deps.nix b/pkgs/games/ue4/cdn-deps.nix
diff --git a/pkgs/games/ue4/default.nix b/pkgs/games/ue4/default.nix
diff --git a/pkgs/games/ue4/generate-expr-from-cdn.sh b/pkgs/games/ue4/generate-expr-from-cdn.sh
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1d545abce3335b1a167e9bf4092ee778696a94f9.patch
