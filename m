From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.djangocms-text-ckeditor: 5.1.6 -> 5.1.7
Date: Tue, 01 Apr 2025 15:10:58 +0000
Message-ID: <395207.patch.39c2411e44ec@nixpkgs.nixlore.dev>
In-Reply-To: <395207@nixpkgs.nixlore.dev>
References: <395207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395207/commits/39c2411e44ec4a5174ba7921a6dcce6ae20c944c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/djangocms-text-ckeditor/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix b/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
index 36ff0f0dc3fb..630923fd0d05 100644
--- a/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
+++ b/pkgs/development/python-modules/djangocms-text-ckeditor/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "djangocms-text-ckeditor";
-  version = "5.1.6";
+  version = "5.1.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "djangocms_text_ckeditor";
-    hash = "sha256-ow2S4FJkO037QUkAf3FheVl2O4BaLw1PSSCVRBhlRX0=";
+    hash = "sha256-xyl2TMXzyFaRGyBDku8fu++DE0G72cYv8AstPwcVnIM=";
   };
 
   build-system = [ setuptools ];
