From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycddl: modernize
Date: Fri, 09 Aug 2024 17:24:13 +0000
Message-ID: <333502.patch.11055104f223@nixpkgs.nixlore.dev>
In-Reply-To: <333502@nixpkgs.nixlore.dev>
References: <333502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333502/commits/11055104f223004da5a52d1a499c85c2fd85a9d4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycddl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
index d6fd1b477684..e55a0dc4bf1a 100644
--- a/pkgs/development/python-modules/pycddl/default.nix
+++ b/pkgs/development/python-modules/pycddl/default.nix
@@ -13,7 +13,7 @@
 buildPythonPackage rec {
   pname = "pycddl";
   version = "0.6.3";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
