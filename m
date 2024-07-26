From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnote: 0.10.2 -> 0.11.0
Date: Fri, 26 Jul 2024 22:33:07 +0000
Message-ID: <330288.patch.dd09d70cc803@nixpkgs.nixlore.dev>
In-Reply-To: <330288@nixpkgs.nixlore.dev>
References: <330288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330288/commits/dd09d70cc8034ba2646388f255fad953779ca749
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flxzt/rnote/compare/v0.10.2...v0.11.0

Changelog: https://github.com/flxzt/rnote/releases/tag/v0.11.0
---
 pkgs/applications/graphics/rnote/Cargo.lock  | 5110 ------------------
 pkgs/applications/graphics/rnote/default.nix |   99 -
 pkgs/by-name/rn/rnote/Cargo.lock             | 4902 +++++++++++++++++
 pkgs/by-name/rn/rnote/package.nix            |   99 +
 pkgs/top-level/all-packages.nix              |    5 -
 5 files changed, 5001 insertions(+), 5214 deletions(-)
 delete mode 100644 pkgs/applications/graphics/rnote/Cargo.lock
 delete mode 100644 pkgs/applications/graphics/rnote/default.nix
 create mode 100644 pkgs/by-name/rn/rnote/Cargo.lock
 create mode 100644 pkgs/by-name/rn/rnote/package.nix

[nixlore: this patch is 263904 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/graphics/rnote/Cargo.lock b/pkgs/applications/graphics/rnote/Cargo.lock
diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
diff --git a/pkgs/by-name/rn/rnote/Cargo.lock b/pkgs/by-name/rn/rnote/Cargo.lock
diff --git a/pkgs/by-name/rn/rnote/package.nix b/pkgs/by-name/rn/rnote/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dd09d70cc8034ba2646388f255fad953779ca749.patch
