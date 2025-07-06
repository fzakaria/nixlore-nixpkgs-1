From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop mrityunjaygr8
Date: Sun, 06 Jul 2025 18:11:49 +0000
Message-ID: <422990.patch.8baa16f2e2c0@nixpkgs.nixlore.dev>
In-Reply-To: <422990@nixpkgs.nixlore.dev>
References: <422990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422990/commits/8baa16f2e2c0b8e93d624b318c53d21f3f2282f4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since April 2023.
---
 maintainers/maintainer-list.nix       | 6 ------
 pkgs/by-name/go/go-jet/package.nix    | 2 +-
 pkgs/by-name/sq/sqlboiler/package.nix | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 50bcabe4a891..a67966f2ddf9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17016,12 +17016,6 @@
     githubId = 4009450;
     name = "Marcelo Giles";
   };
-  mrityunjaygr8 = {
-    email = "mrityunjaysaxena1996@gmail.com";
-    github = "mrityunjaygr8";
-    name = "Mrityunjay Saxena";
-    githubId = 14573967;
-  };
   mrkkrp = {
     email = "markkarpov92@gmail.com";
     github = "mrkkrp";
diff --git a/pkgs/by-name/go/go-jet/package.nix b/pkgs/by-name/go/go-jet/package.nix
index e4e3e054ab96..6a73cadc8488 100644
--- a/pkgs/by-name/go/go-jet/package.nix
+++ b/pkgs/by-name/go/go-jet/package.nix
@@ -50,7 +50,7 @@ buildGoModule rec {
   meta = with lib; {
     homepage = "https://github.com/go-jet/jet";
     description = "Type safe SQL builder with code generation and automatic query result data mapping";
-    maintainers = with maintainers; [ mrityunjaygr8 ];
+    maintainers = with maintainers; [ ];
     license = licenses.asl20;
     mainProgram = "jet";
   };
diff --git a/pkgs/by-name/sq/sqlboiler/package.nix b/pkgs/by-name/sq/sqlboiler/package.nix
index b7eb6f471d09..a50318813da6 100644
--- a/pkgs/by-name/sq/sqlboiler/package.nix
+++ b/pkgs/by-name/sq/sqlboiler/package.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
     homepage = "https://github.com/volatiletech/sqlboiler";
     changelog = "https://github.com/volatiletech/sqlboiler/releases/tag/v${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mrityunjaygr8 ];
+    maintainers = with lib.maintainers; [ ];
     mainProgram = "sqlboiler";
   };
 }
