From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.weasyprint: 64.1 -> 65.0
Date: Mon, 24 Mar 2025 17:23:57 +0000
Message-ID: <392788.patch.e2f48eb91eb6@nixpkgs.nixlore.dev>
In-Reply-To: <392788@nixpkgs.nixlore.dev>
References: <392788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392788/commits/e2f48eb91eb6459726e65a931725ab3ccfd1b1c4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/Kozea/WeasyPrint/releases/tag/v65.0
---
 pkgs/development/python-modules/weasyprint/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
index 7ef86149c1b3..5e4f75bb2249 100644
--- a/pkgs/development/python-modules/weasyprint/default.nix
+++ b/pkgs/development/python-modules/weasyprint/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "weasyprint";
-  version = "64.1";
+  version = "65.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -33,7 +33,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "weasyprint";
-    hash = "sha256-KLAvLGQJuvzhsSINnXanNFh1vTvQjE9t+/UQu5KpR1c=";
+    hash = "sha256-PGed6Wp8hxrgDwjNHncgDzPipJ014gnHIRWTJ1eN+Yg=";
   };
 
   patches = [
@@ -49,8 +49,6 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
-  pythonRelaxDeps = [ "tinycss2" ];
-
   dependencies = [
     cffi
     cssselect2
