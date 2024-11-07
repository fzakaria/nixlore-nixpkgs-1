From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: 1.19.0 -> 1.21.0
Date: Thu, 07 Nov 2024 11:01:38 +0000
Message-ID: <354204.patch.44992762f0cc@nixpkgs.nixlore.dev>
In-Reply-To: <354204@nixpkgs.nixlore.dev>
References: <354204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354204/commits/44992762f0ccfc277fe966f32209b3dc657cc56c
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/detachhead/basedpyright/compare/refs/tags/v1.19.0...v1.21.0

Changelog:
https://github.com/detachhead/basedpyright/releases/tag/1.21.0
---
 .../by-name/ba/basedpyright/package-lock.json | 12120 ----------------
 pkgs/by-name/ba/basedpyright/package.nix      |   122 +-
 pkgs/by-name/ba/basedpyright/update.sh        |    44 -
 3 files changed, 40 insertions(+), 12246 deletions(-)
 delete mode 100644 pkgs/by-name/ba/basedpyright/package-lock.json
 delete mode 100755 pkgs/by-name/ba/basedpyright/update.sh

[nixlore: this patch is 528301 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ba/basedpyright/package-lock.json b/pkgs/by-name/ba/basedpyright/package-lock.json
diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
diff --git a/pkgs/by-name/ba/basedpyright/update.sh b/pkgs/by-name/ba/basedpyright/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/44992762f0ccfc277fe966f32209b3dc657cc56c.patch
