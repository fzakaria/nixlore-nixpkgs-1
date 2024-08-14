From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libdeltachat: move to pkgs/by-name
Date: Wed, 14 Aug 2024 18:02:23 +0000
Message-ID: <334681.patch.7a7b9e09b26d@nixpkgs.nixlore.dev>
In-Reply-To: <334681@nixpkgs.nixlore.dev>
References: <334681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334681/commits/7a7b9e09b26d4a9c2eeeeb2b8df7beac0690edff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdeltachat/Cargo.lock       | 7758 +++++++++++++++++
 .../li/libdeltachat/no-static-lib.patch       |   38 +
 pkgs/by-name/li/libdeltachat/package.nix      |   96 +
 .../libraries/libdeltachat/Cargo.lock         | 7758 -----------------
 .../libraries/libdeltachat/default.nix        |   98 -
 .../libdeltachat/no-static-lib.patch          |   38 -
 pkgs/top-level/all-packages.nix               |    4 -
 7 files changed, 7892 insertions(+), 7898 deletions(-)
 create mode 100644 pkgs/by-name/li/libdeltachat/Cargo.lock
 create mode 100644 pkgs/by-name/li/libdeltachat/no-static-lib.patch
 create mode 100644 pkgs/by-name/li/libdeltachat/package.nix
 delete mode 100644 pkgs/development/libraries/libdeltachat/Cargo.lock
 delete mode 100644 pkgs/development/libraries/libdeltachat/default.nix
 delete mode 100644 pkgs/development/libraries/libdeltachat/no-static-lib.patch

[nixlore: this patch is 400961 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/li/libdeltachat/Cargo.lock b/pkgs/by-name/li/libdeltachat/Cargo.lock
diff --git a/pkgs/by-name/li/libdeltachat/no-static-lib.patch b/pkgs/by-name/li/libdeltachat/no-static-lib.patch
diff --git a/pkgs/by-name/li/libdeltachat/package.nix b/pkgs/by-name/li/libdeltachat/package.nix
diff --git a/pkgs/development/libraries/libdeltachat/Cargo.lock b/pkgs/development/libraries/libdeltachat/Cargo.lock
diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
diff --git a/pkgs/development/libraries/libdeltachat/no-static-lib.patch b/pkgs/development/libraries/libdeltachat/no-static-lib.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7a7b9e09b26d4a9c2eeeeb2b8df7beac0690edff.patch
