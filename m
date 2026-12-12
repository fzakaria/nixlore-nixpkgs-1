From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.timescaledb-apache: 2.32.2 -> 2.32.3
Date: Sat, 12 Dec 2026 09:14:41 +0000
Message-ID: <601212.patch.24ec9da316e0@nixpkgs.nixlore.dev>
In-Reply-To: <601212@nixpkgs.nixlore.dev>
References: <601212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601212/commits/24ec9da316e0b8a706353102ef78ee27349658cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212091441.koxdkw1pJ9cPZeMi_uyBZnQQxBGgliqaej6Py6ZJx80@z>

---
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index ad2e083d7c49..d1f9b2d7545c 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -13,13 +13,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "timescaledb${lib.optionalString (!enableUnfree) "-apache"}";
-  version = "2.32.2";
+  version = "2.32.3";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "timescaledb";
     tag = finalAttrs.version;
-    hash = "sha256-C5qNfrIGlGiN3AMjBbuVfrGrOI/DQZaN+fTAVWoqfh4=";
+    hash = "sha256-RyRm9XcV21fuY5+CaEm9G6i6i9HQuY/BTtGHU1BMLx4=";
   };
 
   nativeBuildInputs = [ cmake ];
