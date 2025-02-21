From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.syrupy: 4.8.1 -> 4.8.2
Date: Fri, 21 Feb 2025 00:01:44 +0000
Message-ID: <383786.patch.46dcbf99386d@nixpkgs.nixlore.dev>
In-Reply-To: <383786@nixpkgs.nixlore.dev>
References: <383786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383786/commits/46dcbf99386dda6b3429a0760958e8f97ebf3caa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/syrupy-project/syrupy/compare/refs/tags/v4.8.1...v4.8.2

Changelog: https://github.com/syrupy-project/syrupy/blob/v4.8.2/CHANGELOG.md
---
 pkgs/development/python-modules/syrupy/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
index 9b8784fe1f9a..500c99428424 100644
--- a/pkgs/development/python-modules/syrupy/default.nix
+++ b/pkgs/development/python-modules/syrupy/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
   poetry-core,
   pytest,
   pytest-xdist,
@@ -11,16 +10,14 @@
 
 buildPythonPackage rec {
   pname = "syrupy";
-  version = "4.8.1";
+  version = "4.8.2";
   pyproject = true;
 
-  disabled = lib.versionOlder python.version "3.8.1";
-
   src = fetchFromGitHub {
     owner = "syrupy-project";
     repo = "syrupy";
     tag = "v${version}";
-    hash = "sha256-H/R2MKXdn/Oqow1Nt2tr45UQqJQs7O72hfA+lRU9V6w=";
+    hash = "sha256-3WC17rtk8FBNEECImIeiLnIFp/qsTGZSHxhh3F5K3G0=";
   };
 
   build-system = [ poetry-core ];
