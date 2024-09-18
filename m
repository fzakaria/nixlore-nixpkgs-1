From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.keyring: 25.3.0 -> 25.4.0
Date: Wed, 18 Sep 2024 00:08:25 +0000
Message-ID: <342681.patch.3a1d25c0e06b@nixpkgs.nixlore.dev>
In-Reply-To: <342681@nixpkgs.nixlore.dev>
References: <342681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342681/commits/3a1d25c0e06b7cb45f75c22d4210713e1501d454
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/keyring/compare/refs/tags/v25.3.0...v25.4.0

Changelog: https://github.com/jaraco/keyring/blob/v25.4.0/NEWS.rst
---
 pkgs/development/python-modules/keyring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index 20ed4c5dfb91..d16fa7232c2c 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "keyring";
-  version = "25.3.0";
+  version = "25.4.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "jaraco";
     repo = "keyring";
     rev = "refs/tags/v${version}";
-    hash = "sha256-P7rm5fkNudUEWdzVPMeGsP9sjBXoCBKojbh5oHhw4y4=";
+    hash = "sha256-B1uU4INod2iSXIftPlDOr7mzWPY3FTpLhUuInl1Hg/M=";
   };
 
   build-system = [ setuptools-scm ];
