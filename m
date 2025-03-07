From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.formencode: 2.1.0 -> 2.1.1
Date: Fri, 07 Mar 2025 19:24:27 +0000
Message-ID: <387994.patch.28a4648821d6@nixpkgs.nixlore.dev>
In-Reply-To: <387994@nixpkgs.nixlore.dev>
References: <387994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387994/commits/28a4648821d6d9db807db07457a42f8ab86ba383
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/formencode/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/formencode/default.nix b/pkgs/development/python-modules/formencode/default.nix
index ab90f40faff4..a249f2e7e9e2 100644
--- a/pkgs/development/python-modules/formencode/default.nix
+++ b/pkgs/development/python-modules/formencode/default.nix
@@ -13,15 +13,14 @@
 
 buildPythonPackage rec {
   pname = "formencode";
-  version = "2.1.0";
+  version = "2.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    pname = "FormEncode";
-    inherit version;
-    hash = "sha256-63TSIweKKM8BX6iJZsbjTy0Y11EnMY1lwUS+2a/EJj8=";
+    inherit pname version;
+    hash = "sha256-4X8WGZ0jLlT2eRIATzrTM827uBoaGhAjis8JurmfkZk=";
   };
 
   postPatch = ''
