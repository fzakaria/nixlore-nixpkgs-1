From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python311Packages.aioesphomeapi: 17.2.0 -> 18.0.7
Date: Sat, 21 Oct 2023 12:44:36 +0000
Message-ID: <262534.patch.cdabf26e66ce@nixpkgs.nixlore.dev>
In-Reply-To: <262534@nixpkgs.nixlore.dev>
References: <262534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262534/commits/cdabf26e66ce4ef2ef65cc63abb9eab79813cf1d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.0
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.1
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.2
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.3
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.4
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.5
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.6
https://github.com/esphome/aioesphomeapi/releases/tag/v18.0.7

https://github.com/esphome/aioesphomeapi/compare/refs/tags/v17.2.0...v18.0.7

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 79ef028fd36e..c77a4dfadda5 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "17.2.0";
+  version = "18.0.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-+yPHIXJ0vHaFO2X3xN+7WIQUlCvoYlGi1N7W+H/ng/0=";
+    hash = "sha256-Jgu9NEFY74Z0mZ2Cz4uaHG0gfywa2nF/H8G1j9YAyrw=";
   };
 
   propagatedBuildInputs = [
