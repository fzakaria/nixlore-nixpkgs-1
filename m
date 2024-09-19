From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.robotframework-seleniumlibrary: 6.5.0 -> 6.6.1
Date: Thu, 19 Sep 2024 00:14:51 +0000
Message-ID: <342910.patch.1ad84e94020b@nixpkgs.nixlore.dev>
In-Reply-To: <342910@nixpkgs.nixlore.dev>
References: <342910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342910/commits/1ad84e94020be9f5e2a512bdb9e0613506dd9fba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robotframework/SeleniumLibrary/compare/refs/tags/v6.5.0...v6.6.1

Changelog: https://github.com/robotframework/SeleniumLibrary/blob/refs/tags/v6.6.1/docs/SeleniumLibrary-6.6.0.rst
           https://github.com/robotframework/SeleniumLibrary/blob/refs/tags/v6.6.1/docs/SeleniumLibrary-6.6.1.rst
---
 .../python-modules/robotframework-seleniumlibrary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
index cfd0c71d38d4..77a5b8be2ad8 100644
--- a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "robotframework-seleniumlibrary";
-  version = "6.5.0";
+  version = "6.6.1";
   pyproject = true;
 
   # no tests included in PyPI tarball
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "robotframework";
     repo = "SeleniumLibrary";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-sB2lWFFpCGgF0XFes84fBBvR8GF+S8aWWJoih+xBmW8=";
+    sha256 = "sha256-ULY0FH1RFQIlhS45LU3vUKi6urZJHiDgi6NdqU5tV2g=";
   };
 
   build-system = [ setuptools ];
