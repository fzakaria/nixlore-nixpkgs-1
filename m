From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages: remove left-over nixosTests arguments
Date: Thu, 24 Apr 2025 08:22:05 +0000
Message-ID: <401351.patch.1a2cd3683e1e@nixpkgs.nixlore.dev>
In-Reply-To: <401351@nixpkgs.nixlore.dev>
References: <401351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401351/commits/1a2cd3683e1e5fae14ebad993f1a872759e365d3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix | 1 -
 pkgs/servers/sql/postgresql/ext/timescaledb.nix        | 1 -
 pkgs/servers/sql/postgresql/ext/tsja.nix               | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
index 3f5be0b2e4a3..b78d948cd26b 100644
--- a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  nixosTests,
   openssl,
   pkg-config,
   postgresql,
diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 5997b18410bb..a440e069d687 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   lib,
   libkrb5,
-  nixosTests,
   openssl,
   postgresql,
   postgresqlBuildExtension,
diff --git a/pkgs/servers/sql/postgresql/ext/tsja.nix b/pkgs/servers/sql/postgresql/ext/tsja.nix
index f9ea021b76b2..1610f414f038 100644
--- a/pkgs/servers/sql/postgresql/ext/tsja.nix
+++ b/pkgs/servers/sql/postgresql/ext/tsja.nix
@@ -2,7 +2,6 @@
   fetchzip,
   lib,
   mecab,
-  nixosTests,
   postgresql,
   postgresqlTestExtension,
   stdenv,
