From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaraco-path: 3.7.0 -> 3.7.1
Date: Fri, 23 Aug 2024 19:57:35 +0000
Message-ID: <336853.patch.661c4b039fd3@nixpkgs.nixlore.dev>
In-Reply-To: <336853@nixpkgs.nixlore.dev>
References: <336853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336853/commits/661c4b039fd3c9ada66d362a9f813d88304089ac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.path/compare/refs/tags/v3.7.0...v3.7.1

Changelog: https://github.com/jaraco/jaraco.path/blob/refs/tags/v3.7.1/NEWS.rst
---
 pkgs/development/python-modules/jaraco-path/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix
index 9dc6c763a2ca..5537811d592d 100644
--- a/pkgs/development/python-modules/jaraco-path/default.nix
+++ b/pkgs/development/python-modules/jaraco-path/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "jaraco-path";
-  version = "3.7.0";
+  version = "3.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaraco";
     repo = "jaraco.path";
     rev = "refs/tags/v${version}";
-    hash = "sha256-P22sA138guKTlOxSxUJ0mU41W16984yYlkZea06juOM=";
+    hash = "sha256-i6FPM4aPfpwLdde1COXZNoKel3sRK8PXnkzy50XvVdw=";
   };
 
   build-system = [ setuptools-scm ];
