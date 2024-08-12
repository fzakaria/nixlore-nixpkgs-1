From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.aioweenect: remove httpx
Date: Mon, 12 Aug 2024 16:58:20 +0000
Message-ID: <334184.patch.1da9dd325cf4@nixpkgs.nixlore.dev>
In-Reply-To: <334184@nixpkgs.nixlore.dev>
References: <334184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334184/commits/1da9dd325cf4d22ae2cb0b956157027317afc52f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioweenect/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aioweenect/default.nix b/pkgs/development/python-modules/aioweenect/default.nix
index 12aa6afaf797..73913cd7d4ba 100644
--- a/pkgs/development/python-modules/aioweenect/default.nix
+++ b/pkgs/development/python-modules/aioweenect/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  httpx,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
@@ -34,10 +33,7 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  dependencies = [
-    aiohttp
-    httpx
-  ];
+  dependencies = [ aiohttp ];
 
   nativeCheckInputs = [
     aresponses
