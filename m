From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] postgresqlPackages.pljava: changelog in meta
Date: Sun, 03 Nov 2024 23:11:47 +0000
Message-ID: <353530.patch.d16484c38660@nixpkgs.nixlore.dev>
In-Reply-To: <353530@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530/commits/d16484c3866008821420c0cf576ff9c8744783c6
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pljava.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
index 7ffb4194eca0..34271d69d71b 100644
--- a/pkgs/servers/sql/postgresql/ext/pljava.nix
+++ b/pkgs/servers/sql/postgresql/ext/pljava.nix
@@ -72,6 +72,7 @@ maven.buildMavenPackage rec {
 
   meta = with lib; {
     description = "PL/Java extension for PostgreSQL";
+    changelog = "https://github.com/tada/pljava/releases/tag/V${lib.replaceStrings [ "." ] [ "_" ] version}";
     homepage = "https://github.com/tada/pljava";
     license = licenses.bsd3;
     platforms = postgresql.meta.platforms;
