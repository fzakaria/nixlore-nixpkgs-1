From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyefergy: format with nixfmt
Date: Tue, 14 May 2024 06:54:10 +0000
Message-ID: <311576.patch.d4df633f26ec@nixpkgs.nixlore.dev>
In-Reply-To: <311576@nixpkgs.nixlore.dev>
References: <311576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311576/commits/d4df633f26ec957828615a90e610beb5051b51b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyefergy/default.nix       | 31 +++++++++----------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pyefergy/default.nix b/pkgs/development/python-modules/pyefergy/default.nix
index 9b9a8a95381e..b7b149294a7e 100644
--- a/pkgs/development/python-modules/pyefergy/default.nix
+++ b/pkgs/development/python-modules/pyefergy/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, aiohttp
-, buildPythonPackage
-, codecov
-, fetchFromGitHub
-, iso4217
-, poetry-core
-, poetry-dynamic-versioning
-, pytest-asyncio
-, pythonOlder
-, pytz
-, types-pytz
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  codecov,
+  fetchFromGitHub,
+  iso4217,
+  poetry-core,
+  poetry-dynamic-versioning,
+  pytest-asyncio,
+  pythonOlder,
+  pytz,
+  types-pytz,
 }:
 
 buildPythonPackage rec {
@@ -40,11 +41,9 @@ buildPythonPackage rec {
   ];
 
   # Tests require network access
-  doCheck  =false;
+  doCheck = false;
 
-  pythonImportsCheck = [
-    "pyefergy"
-  ];
+  pythonImportsCheck = [ "pyefergy" ];
 
   meta = with lib; {
     description = "Python API library for Efergy energy meters";
