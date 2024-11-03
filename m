From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] python312Packages.manim-slides: use opencv-python
Date: Sun, 03 Nov 2024 00:15:26 +0000
Message-ID: <353249.patch.7c2ed11f836f@nixpkgs.nixlore.dev>
In-Reply-To: <353249@nixpkgs.nixlore.dev>
References: <353249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353249/commits/7c2ed11f836f5d89cd8e050f1287446f5c466516
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manim-slides/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
index 9c520c0bde76..e1d349a8e848 100644
--- a/pkgs/development/python-modules/manim-slides/default.nix
+++ b/pkgs/development/python-modules/manim-slides/default.nix
@@ -15,7 +15,7 @@
   jinja2,
   lxml,
   numpy,
-  opencv4,
+  opencv-python,
   pillow,
   pydantic,
   pydantic-extra-types,
@@ -52,8 +52,6 @@ buildPythonPackage rec {
     hatch-fancy-pypi-readme
   ];
 
-  pythonRemoveDeps = [ "opencv-python" ];
-
   pythonRelaxDeps = [
     "rtoml"
     "qtpy"
@@ -67,7 +65,7 @@ buildPythonPackage rec {
       jinja2
       lxml
       numpy
-      opencv4
+      opencv-python
       pillow
       pydantic
       pydantic-extra-types
