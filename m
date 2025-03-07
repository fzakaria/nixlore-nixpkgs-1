From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.borb: remove space
Date: Fri, 07 Mar 2025 20:59:03 +0000
Message-ID: <388025.patch.08cc35ce08ab@nixpkgs.nixlore.dev>
In-Reply-To: <388025@nixpkgs.nixlore.dev>
References: <388025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388025/commits/08cc35ce08ab40adafd87d46bd8e8979d56012e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/borb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/borb/default.nix b/pkgs/development/python-modules/borb/default.nix
index 75f69cf4ee79..111671d8699d 100644
--- a/pkgs/development/python-modules/borb/default.nix
+++ b/pkgs/development/python-modules/borb/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "borb.pdf" ];
 
   disabledTests = [
-    "test_code_files_are_small "
+    "test_code_files_are_small"
     "test_image_has_pdfobject_methods"
   ];
 
