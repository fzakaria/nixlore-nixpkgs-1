From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pluggy: 1.5.0 -> 1.6.0
Date: Wed, 21 May 2025 21:20:49 +0000
Message-ID: <409556.patch.dfa29b41103e@nixpkgs.nixlore.dev>
In-Reply-To: <409556@nixpkgs.nixlore.dev>
References: <409556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409556/commits/dfa29b41103e6944b4f8fbcd29f97a29416935f4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pluggy/compare/refs/tags/1.5.0...refs/tags/1.6.0

Changelog: https://github.com/pytest-dev/pluggy/blob/refs/tags/1.6.0/CHANGELOG.rst
---
 pkgs/development/python-modules/pluggy/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
index 0db2939c705d..d07422bdd20a 100644
--- a/pkgs/development/python-modules/pluggy/default.nix
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -3,23 +3,19 @@
   lib,
   fetchFromGitHub,
   setuptools-scm,
-  pythonOlder,
   callPackage,
 }:
 
 buildPythonPackage rec {
   pname = "pluggy";
-  version = "1.5.0";
-
-  disabled = pythonOlder "3.8";
-
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pluggy";
     tag = version;
-    hash = "sha256-f0DxyZZk6RoYtOEXLACcsOn2B+Hot4U4g5Ogr/hKmOE=";
+    hash = "sha256-pkQjPJuSASWmzwzp9H/UTJBQDr2r2RiofxpF135lAgc=";
   };
 
   build-system = [ setuptools-scm ];
