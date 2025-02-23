From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen-pipe: 0.1.48 -> 0.2.58
Date: Sun, 23 Feb 2025 21:31:06 +0000
Message-ID: <384611.patch.8364cdc2baf2@nixpkgs.nixlore.dev>
In-Reply-To: <384611@nixpkgs.nixlore.dev>
References: <384611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384611/commits/8364cdc2baf2a8419343cdf3f5f9bc3f241b2333
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen-pipe/Cargo.lock        | 6128 ------------
 .../sc/screen-pipe/hardcode-paths.patch       |   13 +
 pkgs/by-name/sc/screen-pipe/lock-deps.patch   | 8808 +++++++++++++++++
 pkgs/by-name/sc/screen-pipe/package.nix       |   79 +-
 4 files changed, 8863 insertions(+), 6165 deletions(-)
 delete mode 100644 pkgs/by-name/sc/screen-pipe/Cargo.lock
 create mode 100644 pkgs/by-name/sc/screen-pipe/hardcode-paths.patch
 create mode 100644 pkgs/by-name/sc/screen-pipe/lock-deps.patch

[nixlore: this patch is 387352 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/sc/screen-pipe/Cargo.lock b/pkgs/by-name/sc/screen-pipe/Cargo.lock
diff --git a/pkgs/by-name/sc/screen-pipe/hardcode-paths.patch b/pkgs/by-name/sc/screen-pipe/hardcode-paths.patch
diff --git a/pkgs/by-name/sc/screen-pipe/lock-deps.patch b/pkgs/by-name/sc/screen-pipe/lock-deps.patch
diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8364cdc2baf2a8419343cdf3f5f9bc3f241b2333.patch
