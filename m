From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.plpgsql_check: 2.11.1 -> 2.12.1
Date: Fri, 11 Dec 2026 23:02:14 +0000
Message-ID: <601077.patch.3315efa636b2@nixpkgs.nixlore.dev>
In-Reply-To: <601077@nixpkgs.nixlore.dev>
References: <601077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601077/commits/3315efa636b21d44bb5ae79c2f0942787394883c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/plpgsql_check.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
index f8924c6dbec5..cee4c980c1c6 100644
--- a/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
+++ b/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "plpgsql-check";
-  version = "2.11.1";
+  version = "2.12.1";
 
   src = fetchFromGitHub {
     owner = "okbob";
     repo = "plpgsql_check";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2IopKRKgBeyzwVhuB4jK+rgmlRBk0LQjKz2PoCAXlGM=";
+    hash = "sha256-/xPJchzN7FhJrvhzwnxFoDsA+/P41X5yrWso9v7kb4k=";
   };
 
   passthru.tests.extension = postgresqlTestExtension {
