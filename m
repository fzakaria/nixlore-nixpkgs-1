From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.resend: 0.8.0 -> 1.0.1
Date: Fri, 10 May 2024 07:31:08 +0000
Message-ID: <310517.patch.d8902a8c5331@nixpkgs.nixlore.dev>
In-Reply-To: <310517@nixpkgs.nixlore.dev>
References: <310517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310517/commits/d8902a8c53312a35b1931fe527daf10a765b24de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/resend/resend-python/compare/refs/tags/v0.8.0...v1.0.1

Changelog: https://github.com/resend/resend-python/releases/tag/v1.0.1
---
 pkgs/development/python-modules/resend/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index 5ce129dd6716..2e3311b6e09f 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -5,11 +5,12 @@
 , pythonOlder
 , pytestCheckHook
 , requests
+, typing-extensions
 }:
 
 buildPythonPackage rec {
   pname = "resend";
-  version = "0.8.0";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +19,7 @@ buildPythonPackage rec {
     owner = "resend";
     repo = "resend-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-6cQtI3it2AS8UdT83fp3y3IcbjSyPmBlQuymN74fBNo=";
+    hash = "sha256-TuumT77SGVIi/zaWd7FJwTZFiwZcyb1RioMcG7QXxgE=";
   };
 
   nativeBuildInputs = [
@@ -27,6 +28,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     requests
+    typing-extensions
   ];
 
   nativeCheckInputs = [
