From: "p0lyw0lf" <p0lyw0lf@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tracerite: 1.1.1 -> 1.1.3
Date: Sat, 28 Jun 2025 20:45:28 +0000
Message-ID: <420843.patch.848d938b11ab@nixpkgs.nixlore.dev>
In-Reply-To: <420843@nixpkgs.nixlore.dev>
References: <420843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420843/commits/848d938b11abfd8f6241410c3ba895229ab718ca
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tracerite/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index 9a4d9df7a0a7..38054a3ebdb5 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "tracerite";
-  version = "1.1.1";
+  version = "1.1.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,14 +20,13 @@ buildPythonPackage rec {
     owner = "sanic-org";
     repo = "tracerite";
     tag = "v${version}";
-    hash = "sha256-rI1MNdYl/P64tUHyB3qV9gfLbGbCVOXnEFoqFTkaqgg=";
+    hash = "sha256-T210vRXFWlTs5ke13DVvZEVsonXiT+g6xSI63+DxLXc=";
   };
 
   build-system = [ setuptools-scm ];
 
   dependencies = [
     html5tagger
-    setuptools
   ];
 
   postInstall = ''
@@ -42,7 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Tracebacks for Humans in Jupyter notebooks";
     homepage = "https://github.com/sanic-org/tracerite";
-    changelog = "https://github.com/sanic-org/tracerite/releases/tag/v${version}";
+    changelog = "https://github.com/sanic-org/tracerite/releases/tag/${src.tag}";
     license = licenses.unlicense;
     maintainers = with maintainers; [ p0lyw0lf ];
   };
