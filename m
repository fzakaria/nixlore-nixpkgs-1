From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] sbclPackages.history-tree: 0.1.2 -> 0.1.2-unstable-2024-03-25
Date: Sat, 01 Jun 2024 13:38:58 +0000
Message-ID: <316427.patch.46c2b9c880ce@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427/commits/46c2b9c880cee5a3bf0c8792ba8d7588c9de46b1
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 2bd64753851e..88762816f2c5 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -350,14 +350,14 @@ let
   };
 
 
-  history-tree = build-asdf-system rec {
+  history-tree = build-asdf-system {
     pname = "history-tree";
-    version = "0.1.2";
+    version = "0.1.2-unstable-2024-03-25";
     src = pkgs.fetchFromGitHub {
       owner = "atlas-engineer";
       repo = "history-tree";
-      rev = version;
-      hash = "sha256-wpVONvShNnvrPOlbNoX/t9sYiwxnIKnnJaJyALEyeNg=";
+      rev = "e26181adcca86be4cba39d0e8015a4e50f1eb105";
+      hash = "sha256-GNstsd3QohuwbVhd/gJp4O9OZaqKjx1/XDm3OyQn888=";
     };
     lispLibs = with self; [
       alexandria
