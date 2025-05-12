From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docformatter: 1.7.5 -> 1.7.7
Date: Mon, 12 May 2025 08:05:49 +0000
Message-ID: <406388.patch.a54e95ef866d@nixpkgs.nixlore.dev>
In-Reply-To: <406388@nixpkgs.nixlore.dev>
References: <406388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406388/commits/a54e95ef866d3d2c460e704af8297a8768cab5ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docformatter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docformatter/default.nix b/pkgs/development/python-modules/docformatter/default.nix
index 7a6aa0c1b0cf..188d0d2bc487 100644
--- a/pkgs/development/python-modules/docformatter/default.nix
+++ b/pkgs/development/python-modules/docformatter/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "docformatter";
-  version = "1.7.5";
+  version = "1.7.7";
 
   disabled = pythonOlder "3.7";
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "PyCQA";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-QUjeG84KwI5Y3MU1wrmjHBXU2tEJ0CuiR3Y/S+dX7Gs=";
+    hash = "sha256-eLjaHso1p/nD9K0E+HkeBbnCnvjZ1sdpfww9tzBh0TI=";
   };
 
   patches = [ ./test-path.patch ];
@@ -57,7 +57,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "docformatter" ];
 
   meta = {
-    changelog = "https://github.com/PyCQA/docformatter/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/PyCQA/docformatter/blob/${src.tag}/CHANGELOG.md";
     description = "Formats docstrings to follow PEP 257";
     mainProgram = "docformatter";
     homepage = "https://github.com/myint/docformatter";
