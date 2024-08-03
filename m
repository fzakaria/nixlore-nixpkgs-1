From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.yalexs: 6.4.2 -> 6.4.3
Date: Sat, 03 Aug 2024 19:43:59 +0000
Message-ID: <332065.patch.0390b75d5b57@nixpkgs.nixlore.dev>
In-Reply-To: <332065@nixpkgs.nixlore.dev>
References: <332065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332065/commits/0390b75d5b577e86b04b4631f48ac0248cb0522f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/refs/tags/v6.4.2...v6.4.3

Changelog: https://github.com/bdraco/yalexs/releases/tag/v6.4.3
---
 pkgs/development/python-modules/yalexs/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 0dfee73c80a3..ce2f51f08382 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -7,20 +7,20 @@
   buildPythonPackage,
   ciso8601,
   fetchFromGitHub,
-  pubnub,
+  freenub,
+  poetry-core,
   pyjwt,
   pytestCheckHook,
   python-dateutil,
   pythonOlder,
-  requests,
   requests-mock,
-  poetry-core,
+  requests,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "6.4.2";
+  version = "6.4.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "yalexs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0EvQj+aKzpnehvI5IS3DBaJOp4wYpAWwkkaOLgwtdJs=";
+    hash = "sha256-LfK5xh1MBoWD3/Ae2Hxx0dOFoBkRZUqfudrleXluGzk=";
   };
 
   postPatch = ''
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     aiofiles
     aiohttp
     ciso8601
-    pubnub
+    freenub
     pyjwt
     python-dateutil
     requests
