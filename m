From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.plv8: fix meta.changelog
Date: Wed, 09 Jul 2025 14:53:13 +0000
Message-ID: <423803.patch.89e61ffdd6ce@nixpkgs.nixlore.dev>
In-Reply-To: <423803@nixpkgs.nixlore.dev>
References: <423803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423803/commits/89e61ffdd6cead0c7f0573f1ddb0488a90f78562
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b5ba681ba9510981a2846c189e998d16d53b3137)
---
 pkgs/servers/sql/postgresql/ext/plv8/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plv8/package.nix b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
index 73e0288c0a77..c023eaf8c163 100644
--- a/pkgs/servers/sql/postgresql/ext/plv8/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
@@ -132,7 +132,7 @@ postgresqlBuildExtension (finalAttrs: {
   meta = {
     description = "V8 Engine Javascript Procedural Language add-on for PostgreSQL";
     homepage = "https://plv8.github.io/";
-    changelog = "https://github.com/plv8/plv8/blob/r${finalAttrs.version}/Changes";
+    changelog = "https://github.com/plv8/plv8/blob/v${finalAttrs.version}/Changes";
     maintainers = [ ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.postgresql;
