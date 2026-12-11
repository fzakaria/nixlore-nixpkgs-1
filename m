From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eliot: 1.18.0 -> 1.18.1
Date: Fri, 11 Dec 2026 13:59:59 +0000
Message-ID: <600823.patch.c5eeaa0bb605@nixpkgs.nixlore.dev>
In-Reply-To: <600823@nixpkgs.nixlore.dev>
References: <600823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600823/commits/c5eeaa0bb60518a9053453eb5c6d40bbf2a9ca91
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/itamarst/eliot/compare/1.18.0...1.18.1

Changelog: https://github.com/itamarst/eliot/blob/1.18.1/docs/source/news.rst
---
 pkgs/development/python-modules/eliot/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index 2034ac4920e7..b485190af8e3 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -11,7 +11,7 @@
 
   # dependencies
   boltons,
-  orjson,
+  meteorjson,
   pyrsistent,
   zope-interface,
 
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "eliot";
-  version = "1.18.0";
+  version = "1.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "itamarst";
     repo = "eliot";
     tag = finalAttrs.version;
-    hash = "sha256-YUvHdnpWtsy2NlrVLaaewcUPKGLfdfX/zvowV0jcXuw=";
+    hash = "sha256-szp/ACR9F9pENOGdwPtuOkGrws5PyFMMBkcKho78kyU=";
   };
 
   build-system = [
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     boltons
-    orjson
+    meteorjson
     pyrsistent
     zope-interface
   ];
