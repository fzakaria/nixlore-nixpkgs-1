From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/53] python3Packages.aioesphomeapi: 30.2.0 -> 32.2.1 (#405130)
Date: Wed, 11 Jun 2025 19:39:08 +0000
Message-ID: <415930.patch.f6b34528ac2c@nixpkgs.nixlore.dev>
In-Reply-To: <415930@nixpkgs.nixlore.dev>
References: <415930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415930/commits/f6b34528ac2c933aee1a61bfa14e69c458bbb1e8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/aioesphomeapi/releases/tag/v31.0.0
https://github.com/esphome/aioesphomeapi/releases/tag/v31.0.1
https://github.com/esphome/aioesphomeapi/releases/tag/v31.1.0
https://github.com/esphome/aioesphomeapi/releases/tag/v32.0.0
https://github.com/esphome/aioesphomeapi/releases/tag/v32.1.0
https://github.com/esphome/aioesphomeapi/releases/tag/v32.2.0
https://github.com/esphome/aioesphomeapi/releases/tag/v32.2.1
---
 pkgs/development/python-modules/aioesphomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioesphomeapi/default.nix b/pkgs/development/python-modules/aioesphomeapi/default.nix
index 3002e405e6d0..b3c309d11b75 100644
--- a/pkgs/development/python-modules/aioesphomeapi/default.nix
+++ b/pkgs/development/python-modules/aioesphomeapi/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "aioesphomeapi";
-  version = "30.2.0";
+  version = "32.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "esphome";
     repo = "aioesphomeapi";
     tag = "v${version}";
-    hash = "sha256-2mH1+/58DSWYWl/mTBsCp6r77OUNWV5rR+4mnbKV9PE=";
+    hash = "sha256-1ZepZJdJosPPdFhx8PwArIaoz415GfA1vfc3JJ77LNo=";
   };
 
   build-system = [
