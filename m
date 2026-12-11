From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eliot: 1.18.0 -> 1.18.1
Date: Fri, 11 Dec 2026 13:59:59 +0000
Message-ID: <600823.patch.fdf21893f8bc@nixpkgs.nixlore.dev>
In-Reply-To: <600823@nixpkgs.nixlore.dev>
References: <600823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600823/commits/fdf21893f8bc5ca74c56433250aece66210e86e7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/itamarst/eliot/compare/1.18.0...1.18.1

Changelog: https://github.com/itamarst/eliot/blob/1.18.1/docs/source/news.rst
---
 pkgs/development/python-modules/eliot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index 2034ac4920e7..7eb7836ba738 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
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
