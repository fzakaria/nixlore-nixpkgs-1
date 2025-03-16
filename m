From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/72] postgresqlPackages.pg_safeupdate: remove hash for v12
Date: Sun, 16 Mar 2025 20:38:32 +0000
Message-ID: <390487.patch.aefde28f058c@nixpkgs.nixlore.dev>
In-Reply-To: <390487@nixpkgs.nixlore.dev>
References: <390487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390487/commits/aefde28f058cbf9bd96a53bcea7ba86dc7959433
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v12 had been removed from nixpkgs a while ago.
---
 pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
index b3cca02a3a25..c551aca7df8f 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_safeupdate.nix
@@ -7,10 +7,6 @@
 }:
 
 with {
-  "12" = {
-    version = "1.4";
-    sha256 = "sha256-1cyvVEC9MQGMr7Tg6EUbsVBrMc8ahdFS3+CmDkmAq4Y=";
-  };
   "13" = {
     version = "1.4";
     hash = "sha256-1cyvVEC9MQGMr7Tg6EUbsVBrMc8ahdFS3+CmDkmAq4Y=";
