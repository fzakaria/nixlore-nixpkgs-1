From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.beartype: 0.19.0 -> 0.20.2
Date: Mon, 03 Mar 2025 20:41:58 +0000
Message-ID: <386826.patch.a602c126a668@nixpkgs.nixlore.dev>
In-Reply-To: <386826@nixpkgs.nixlore.dev>
References: <386826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386826/commits/a602c126a668f1c1c08070ebac1c6d3fda17121c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beartype/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/beartype/default.nix b/pkgs/development/python-modules/beartype/default.nix
index 553166812192..120d8b1fc19e 100644
--- a/pkgs/development/python-modules/beartype/default.nix
+++ b/pkgs/development/python-modules/beartype/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "beartype";
-  version = "0.19.0";
+  version = "0.20.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beartype";
     repo = "beartype";
     tag = "v${version}";
-    hash = "sha256-uUwqgK7K8x61J7A6S/DGLJljSKABxsbOCsFBDtsameU=";
+    hash = "sha256-/jIQJEkRv5CxwrDofHkCQ9kkFpQwH2YCykwm9yDCqKM=";
   };
 
   build-system = [ hatchling ];
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Fast runtime type checking for Python";
     homepage = "https://github.com/beartype/beartype";
-    changelog = "https://github.com/beartype/beartype/releases/tag/v${version}";
+    changelog = "https://github.com/beartype/beartype/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
