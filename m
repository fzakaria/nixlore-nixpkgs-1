From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pystache: 0.6.7 -> 0.6.8
Date: Fri, 21 Mar 2025 10:11:29 +0000
Message-ID: <391797.patch.52bdd0f8d0b6@nixpkgs.nixlore.dev>
In-Reply-To: <391797@nixpkgs.nixlore.dev>
References: <391797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391797/commits/52bdd0f8d0b65d361851e9c6571a75070a0455f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystache/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pystache/default.nix b/pkgs/development/python-modules/pystache/default.nix
index 226d172a95e2..12f2d672673b 100644
--- a/pkgs/development/python-modules/pystache/default.nix
+++ b/pkgs/development/python-modules/pystache/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pystache";
-  version = "0.6.7";
+  version = "0.6.8";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "PennyDreadfulMTG";
     repo = "pystache";
     tag = "v${version}";
-    hash = "sha256-kfR3ZXbrCDrIVOh4bcOTXqg9D56YQrIyV0NthStga5U=";
+    hash = "sha256-UVmDpg7wCPnY+1BZqujIYdgt/AT4gZ+RTYdD+ORQhzE=";
   };
 
   build-system = [
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Framework-agnostic, logic-free templating system inspired by ctemplate and et";
-    homepage = "https://github.com/defunkt/pystache";
+    homepage = "https://github.com/PennyDreadfulMTG/pystache";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.nickcao ];
   };
