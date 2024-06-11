From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] duckdb,python311Packages.duckdb: add paparodeo to maintainers
Date: Tue, 11 Jun 2024 09:40:28 +0000
Message-ID: <319030.patch.c06f3dfa55a9@nixpkgs.nixlore.dev>
In-Reply-To: <319030@nixpkgs.nixlore.dev>
References: <319030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319030/commits/c06f3dfa55a903d71711dda01b1e239e815acf3d
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/duckdb/default.nix      | 2 +-
 pkgs/development/python-modules/duckdb/default.nix | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
index c222b117fff9..4ad7110df8b1 100644
--- a/pkgs/development/libraries/duckdb/default.nix
+++ b/pkgs/development/libraries/duckdb/default.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://duckdb.org/";
     license = licenses.mit;
     mainProgram = "duckdb";
-    maintainers = with maintainers; [ costrouc cpcloud ];
+    maintainers = with maintainers; [ costrouc cpcloud paparodeo ];
     platforms = platforms.all;
   };
 })
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index 132f72d70ee5..174230ae1108 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -96,6 +96,9 @@ buildPythonPackage rec {
     description = "Python binding for DuckDB";
     homepage = "https://duckdb.org/";
     license = licenses.mit;
-    maintainers = with maintainers; [ cpcloud ];
+    maintainers = with maintainers; [
+      cpcloud
+      paparodeo
+    ];
   };
 }
