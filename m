From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] gitbutler-ui: Revert "Update lockfile instructions to use pnpm-lock-export"
Date: Sun, 18 Feb 2024 05:35:25 +0000
Message-ID: <289664.patch.2279a50b19fa@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664/commits/2279a50b19fa3d1292a67e88a956f1e7d17276df
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e7d5f72d5049bab57d341c0fa8855332fed7a022.
---
 pkgs/by-name/gi/gitbutler-ui/package.nix |   14 +-
 pkgs/by-name/gi/gitbutler-ui/yarn.lock   | 6215 +++++++++++-----------
 2 files changed, 3252 insertions(+), 2977 deletions(-)

[nixlore: this patch is 370070 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gi/gitbutler-ui/package.nix b/pkgs/by-name/gi/gitbutler-ui/package.nix
diff --git a/pkgs/by-name/gi/gitbutler-ui/yarn.lock b/pkgs/by-name/gi/gitbutler-ui/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/2279a50b19fa3d1292a67e88a956f1e7d17276df.patch
