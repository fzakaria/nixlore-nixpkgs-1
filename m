From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.yalexs: 8.7.1 -> 8.10.0
Date: Mon, 07 Oct 2024 07:52:44 +0000
Message-ID: <347041.patch.1d9f3d535f1b@nixpkgs.nixlore.dev>
In-Reply-To: <347041@nixpkgs.nixlore.dev>
References: <347041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347041/commits/1d9f3d535f1b2c6efa2355d3b1849b8072c12a4e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/refs/tags/v8.7.1...v8.10.0

Changelog: https://github.com/bdraco/yalexs/blob/refs/tags/v8.10.0/CHANGELOG.md
---
 pkgs/development/python-modules/yalexs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 7505c8e5449f..f55c4b98416b 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -9,6 +9,7 @@
   fetchFromGitHub,
   freenub,
   poetry-core,
+  propcache,
   pyjwt,
   pytest-asyncio,
   pytest-cov-stub,
@@ -24,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "8.7.1";
+  version = "8.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -33,7 +34,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "yalexs";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+1Ff0VttUm9cwrEWNiKQfBmYjrtA3AZxWVm/iU21XCE=";
+    hash = "sha256-0fC12QsCOgFc6GJk5T7kCjVHe9W4Fhwmtv3dwJVh9mM=";
   };
 
   build-system = [ poetry-core ];
@@ -45,6 +46,7 @@ buildPythonPackage rec {
     aiohttp
     ciso8601
     freenub
+    propcache
     pyjwt
     python-dateutil
     python-socketio
