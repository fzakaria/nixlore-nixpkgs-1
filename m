From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.jaraco-path: 3.7.1 -> 3.7.2
Date: Sat, 19 Apr 2025 05:11:49 +0000
Message-ID: <399957.patch.647255e3747d@nixpkgs.nixlore.dev>
In-Reply-To: <399957@nixpkgs.nixlore.dev>
References: <399957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399957/commits/647255e3747d55620b3ac4417608b674f387195b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.path/compare/v3.7.1...v3.7.2

Changelog: https://github.com/jaraco/jaraco.path/blob/v3.7.2/NEWS.rst
---
 pkgs/development/python-modules/jaraco-path/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index 1caac746f998..1fdc2213128a 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jaraco-path";
-  version = "3.7.1";
+  version = "3.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaraco";
     repo = "jaraco.path";
     tag = "v${version}";
-    hash = "sha256-i6FPM4aPfpwLdde1COXZNoKel3sRK8PXnkzy50XvVdw=";
+    hash = "sha256-uLkNMhB7aeDJ3fF0Ynjd8MD6+CTKKH8vsB5cH9RPcok=";
   };
 
   build-system = [ setuptools-scm ];
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
-    changelog = "https://github.com/jaraco/jaraco.path/blob/${src.rev}/NEWS.rst";
+    changelog = "https://github.com/jaraco/jaraco.path/blob/${src.tag}/NEWS.rst";
     description = "Miscellaneous path functions";
     homepage = "https://github.com/jaraco/jaraco.path";
     license = lib.licenses.mit;
