From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.symspellpy: 6.7.8 -> 6.9.0
Date: Wed, 12 Mar 2025 01:16:22 +0000
Message-ID: <389132.patch.633ed918c27c@nixpkgs.nixlore.dev>
In-Reply-To: <389132@nixpkgs.nixlore.dev>
References: <389132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389132/commits/633ed918c27cd62392bed80291222d806d7f54de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/symspellpy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/symspellpy/default.nix b/pkgs/development/python-modules/symspellpy/default.nix
index 814ad9f7ecfe..0123f1a8bba2 100644
--- a/pkgs/development/python-modules/symspellpy/default.nix
+++ b/pkgs/development/python-modules/symspellpy/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "symspellpy";
-  version = "6.7.8";
+  version = "6.9.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "mammothb";
     repo = "symspellpy";
     tag = "v${version}";
-    hash = "sha256-ZnkZE7v4o0o6iPdkjCycDgVdLhsE3Vn1uuGT7o0F86I=";
+    hash = "sha256-isxANYSiwN8pQ7/XfMtO7cyoGdTyrXYOZ6C5rDJsJIs=";
   };
 
   build-system = [ setuptools ];
@@ -50,7 +50,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python port of SymSpell v6.7.1, which provides much higher speed and lower memory consumption";
     homepage = "https://github.com/mammothb/symspellpy";
-    changelog = "https://github.com/mammothb/symspellpy/releases/tag/v${version}";
+    changelog = "https://github.com/mammothb/symspellpy/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ vizid ];
   };
