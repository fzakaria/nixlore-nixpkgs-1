From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyiskra: 0.1.15 -> 0.1.17
Date: Thu, 20 Mar 2025 18:38:58 +0000
Message-ID: <391633.patch.e25c16e0df1e@nixpkgs.nixlore.dev>
In-Reply-To: <391633@nixpkgs.nixlore.dev>
References: <391633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391633/commits/e25c16e0df1eb2d7b79444d59efc4f0d8099bb7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyiskra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyiskra/default.nix b/pkgs/development/python-modules/pyiskra/default.nix
index c52242f8ed5b..81839a2b7bde 100644
--- a/pkgs/development/python-modules/pyiskra/default.nix
+++ b/pkgs/development/python-modules/pyiskra/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pyiskra";
-  version = "0.1.15";
+  version = "0.1.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Iskramis";
     repo = "pyiskra";
     tag = "v${version}";
-    hash = "sha256-LIrhd2gDqa1AehnG0WVQKUNbFTuFkLcHwqNAjFejYk0=";
+    hash = "sha256-LpiylQe/8bBIlFLmrbIEOyeqHgHzW9SaG71O7y28Rkg=";
   };
 
   build-system = [ setuptools ];
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/Iskramis/pyiskra/releases/tag/v${version}";
+    changelog = "https://github.com/Iskramis/pyiskra/releases/tag/${src.tag}";
     description = "Python Iskra devices interface";
     homepage = "https://github.com/Iskramis/pyiskra";
     license = lib.licenses.gpl3Only;
