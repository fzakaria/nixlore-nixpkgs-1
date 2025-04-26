From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ml-collections: 1.0.0 -> 1.1.0
Date: Sat, 26 Apr 2025 11:09:25 +0000
Message-ID: <402002.patch.6876da5c9887@nixpkgs.nixlore.dev>
In-Reply-To: <402002@nixpkgs.nixlore.dev>
References: <402002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402002/commits/6876da5c9887449879da58e9c20289ec19656203
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ml-collections/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
index 896e36527058..25eeecf1ae1f 100644
--- a/pkgs/development/python-modules/ml-collections/default.nix
+++ b/pkgs/development/python-modules/ml-collections/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "ml-collections";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
   build-system = [ flit-core ];
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "google";
     repo = "ml_collections";
     tag = "v${version}";
-    hash = "sha256-QUhwkfffjA6gKd6lTmEgnnoUeJOu82mfFPBta9/iebg=";
+    hash = "sha256-G9+UBqHalzI3quR8T5NEgJs+ep60ffFw9vyTTZDeZ9M=";
   };
 
   dependencies = [
