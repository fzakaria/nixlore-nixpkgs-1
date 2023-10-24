From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.aioesphomeapi: 18.0.7 -> 18.0.12
Date: Tue, 24 Oct 2023 10:02:46 +0000
Message-ID: <263104.patch.47053b8d64b0@nixpkgs.nixlore.dev>
In-Reply-To: <263104@nixpkgs.nixlore.dev>
References: <263104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263104/commits/47053b8d64b046075b9ba3ed5b18041cffb5ca19
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.8
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.9
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.10
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.11
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.12
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index c77a4dfadda5..2f703049c0ac 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "18.0.7";
+  version = "18.0.12";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-Jgu9NEFY74Z0mZ2Cz4uaHG0gfywa2nF/H8G1j9YAyrw=";
+    hash = "sha256-tTDeJJ/TscUttURftVHOCx2wDc6yLEuFxESrQR2l8hg=";
   };
 
   propagatedBuildInputs = [
