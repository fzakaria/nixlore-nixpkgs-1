From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] postgresqlPackages.plr: 8.4.7 -> 8.4.8
Date: Thu, 03 Jul 2025 16:02:46 +0000
Message-ID: <422133.patch.adaab0a3f9a3@nixpkgs.nixlore.dev>
In-Reply-To: <422133@nixpkgs.nixlore.dev>
References: <422133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422133/commits/adaab0a3f9a3e2fe71e8b47c44128b9b43786459
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/postgres-plr/plr/blob/master/changelog.md#848---2025-05-17
---
 pkgs/servers/sql/postgresql/ext/plr.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plr.nix b/pkgs/servers/sql/postgresql/ext/plr.nix
index ae3f7ecaaf20..731bb75cc7d6 100644
--- a/pkgs/servers/sql/postgresql/ext/plr.nix
+++ b/pkgs/servers/sql/postgresql/ext/plr.nix
@@ -13,13 +13,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "plr";
-  version = "8.4.7";
+  version = "8.4.8";
 
   src = fetchFromGitHub {
     owner = "postgres-plr";
     repo = "plr";
     tag = "REL${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-PdvFEmtKfLT/xfaf6obomPR5hKC9F+wqpfi1heBphRk=";
+    hash = "sha256-FLL61HsZ6WaWBP9NqrJjhMFSVyVBIpVO0wv+kXMuAaU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
