From: "euxane" <euxane.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jupysql: 0.10.11 -> 0.10.12
Date: Sun, 14 Jul 2024 11:41:11 +0000
Message-ID: <327089.patch.59279203645c@nixpkgs.nixlore.dev>
In-Reply-To: <327089@nixpkgs.nixlore.dev>
References: <327089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327089/commits/59279203645c537beac17511e0bd7f7c6ab1dcbd
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupysql/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jupysql/default.nix b/pkgs/development/python-modules/jupysql/default.nix
index de21f76224e7..eadaa48592f8 100644
--- a/pkgs/development/python-modules/jupysql/default.nix
+++ b/pkgs/development/python-modules/jupysql/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "jupysql";
-  version = "0.10.11";
+  version = "0.10.12";
 
   pyproject = true;
   disabled = pythonOlder "3.7";
@@ -40,11 +40,9 @@ buildPythonPackage rec {
     owner = "ploomber";
     repo = "jupysql";
     rev = "refs/tags/${version}";
-    hash = "sha256-A9zTjH+9RYKcgy4mI6uOMHOc46om06y1zK3IbxeVcWE=";
+    hash = "sha256-xq4yLJTqqqiN8L85jrUnVxAZHfmR3LS0/gwqtF89qJE=";
   };
 
-  pythonRelaxDeps = [ "sqlalchemy" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
