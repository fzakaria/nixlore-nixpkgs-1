From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.spsdk: relax python dependencies
Date: Fri, 12 Jan 2024 23:39:25 +0000
Message-ID: <280614.patch.030b924be062@nixpkgs.nixlore.dev>
In-Reply-To: <280614@nixpkgs.nixlore.dev>
References: <280614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280614/commits/030b924be062c8840e4e9d83b8cd3fbdd55bdd66
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spsdk/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index 5015535680fb..808b4b94b4f0 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -26,6 +26,7 @@
 , pyocd
 , pypemicro
 , pyserial
+, requests
 , ruamel-yaml
 , setuptools
 , sly
@@ -63,6 +64,8 @@ buildPythonPackage rec {
     "pylink-square"
     "pyocd"
     "typing-extensions"
+    "click"
+    "ruamel.yaml"
   ];
 
   pythonRemoveDeps = [
@@ -93,6 +96,7 @@ buildPythonPackage rec {
     pyocd
     pypemicro
     pyserial
+    requests
     ruamel-yaml
     sly
     typing-extensions
