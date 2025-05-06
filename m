From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm-lock-export: drop
Date: Tue, 06 May 2025 21:21:21 +0000
Message-ID: <404755.patch.9260a0c7b796@nixpkgs.nixlore.dev>
In-Reply-To: <404755@nixpkgs.nixlore.dev>
References: <404755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404755/commits/9260a0c7b79614cfc882065fe9fe4c6b73e326f4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo has been deleted, the build seems to only succeed
because of a cached source.
---
 .../web/pnpm-lock-export/default.nix          |    36 -
 .../web/pnpm-lock-export/package-lock.json    | 10001 ----------------
 .../web/pnpm-lock-export/update.sh            |    43 -
 pkgs/top-level/all-packages.nix               |     2 -
 4 files changed, 10082 deletions(-)
 delete mode 100644 pkgs/development/web/pnpm-lock-export/default.nix
 delete mode 100644 pkgs/development/web/pnpm-lock-export/package-lock.json
 delete mode 100755 pkgs/development/web/pnpm-lock-export/update.sh

[nixlore: this patch is 385934 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/pnpm-lock-export/default.nix b/pkgs/development/web/pnpm-lock-export/default.nix
diff --git a/pkgs/development/web/pnpm-lock-export/package-lock.json b/pkgs/development/web/pnpm-lock-export/package-lock.json
diff --git a/pkgs/development/web/pnpm-lock-export/update.sh b/pkgs/development/web/pnpm-lock-export/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9260a0c7b79614cfc882065fe9fe4c6b73e326f4.patch
