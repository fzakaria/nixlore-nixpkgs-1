From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pint: 0.24.3 -> 0.24.4
Date: Thu, 19 Dec 2024 09:19:15 +0000
Message-ID: <366472.patch.74b62ed64c3f@nixpkgs.nixlore.dev>
In-Reply-To: <366472@nixpkgs.nixlore.dev>
References: <366472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366472/commits/74b62ed64c3f95545247889bc0b890c52ded2f2a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgrecco/pint/compare/refs/tags/0.24.3...0.24.4

Changelog: https://github.com/hgrecco/pint/blob/0.24.4/CHANGES
---
 pkgs/development/python-modules/pint/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pint/default.nix b/pkgs/development/python-modules/pint/default.nix
index 1339b39505a9..cba05dbd641a 100644
--- a/pkgs/development/python-modules/pint/default.nix
+++ b/pkgs/development/python-modules/pint/default.nix
@@ -9,7 +9,7 @@
   setuptools-scm,
 
   # dependencies
-  appdirs,
+  platformdirs,
   flexcache,
   flexparser,
   typing-extensions,
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "pint";
-  version = "0.24.3";
+  version = "0.24.4";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "hgrecco";
     repo = "pint";
     rev = "refs/tags/${version}";
-    hash = "sha256-PJEgwshTBIqmKMEro+IT+7v4dab3qD7I45OuTOJloR0=";
+    hash = "sha256-Pr+BRLj6BjEDwKJ24qxmfiJswpgQJDumAx3rT6tQHSY=";
   };
 
   build-system = [
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    appdirs
+    platformdirs
     flexcache
     flexparser
     typing-extensions
