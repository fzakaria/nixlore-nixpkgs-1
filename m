From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yarl: 1.20.0 -> 1.21.1
Date: Thu, 03 Jul 2025 17:22:25 +0000
Message-ID: <422157.patch.0d01fb801477@nixpkgs.nixlore.dev>
In-Reply-To: <422157@nixpkgs.nixlore.dev>
References: <422157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422157/commits/0d01fb801477eb1502507d2075e713008d213fd0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/yarl/blob/v1.21.1/CHANGES.rst
---
 pkgs/development/python-modules/yarl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
index 0061b635ce6b..5805d35482d1 100644
--- a/pkgs/development/python-modules/yarl/default.nix
+++ b/pkgs/development/python-modules/yarl/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  cython,
+  cython_3_1,
   expandvars,
   setuptools,
   idna,
@@ -17,18 +17,18 @@
 
 buildPythonPackage rec {
   pname = "yarl";
-  version = "1.20.0";
+  version = "1.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "yarl";
     tag = "v${version}";
-    hash = "sha256-O1ImUy+F+Ekj+Sij4XKC1cguTbbOPQbD2V5DpwDSxto=";
+    hash = "sha256-YN2Gn/wokwbBbVcKvqNNJZ8eZKxwwdKbA84kPsx1Dg0=";
   };
 
   build-system = [
-    cython
+    cython_3_1
     expandvars
     setuptools
   ];
