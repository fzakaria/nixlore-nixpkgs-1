From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python311Packages.gitpython: 3.1.32 -> 3.1.33
Date: Mon, 30 Oct 2023 18:39:01 +0000
Message-ID: <264417.patch.36e749cbca16@nixpkgs.nixlore.dev>
In-Reply-To: <264417@nixpkgs.nixlore.dev>
References: <264417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264417/commits/36e749cbca16b153dc6a1a14305fbd401941e044
X-GitHub-Login: kohrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gitpython-developers/GitPython/compare/refs/tags/3.1.32...3.1.33

Changelog: https://github.com/gitpython-developers/GitPython/blob/3.1.33/doc/source/changes.rst
(cherry picked from commit 7b42c82b10ba6097389842c610118f9a32875a45)
---
 pkgs/development/python-modules/gitpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
index 79cefa48656c..8721df4bf36a 100644
--- a/pkgs/development/python-modules/gitpython/default.nix
+++ b/pkgs/development/python-modules/gitpython/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "gitpython";
-  version = "3.1.32";
+  version = "3.1.33";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "gitpython-developers";
     repo = "GitPython";
     rev = "refs/tags/${version}";
-    hash = "sha256-Bhgu57w5QYfq5hlTh5gCJhbdwUMU+u0nrova/2V2ed0=";
+    hash = "sha256-SqpoI8QnynHRHUdenMrOAGib/SDpix4rSXfEes4xt/Y=";
   };
 
   propagatedBuildInputs = [
