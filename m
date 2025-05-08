From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.granian: 2.2.5 -> 2.2.6
Date: Thu, 08 May 2025 03:26:05 +0000
Message-ID: <405123.patch.c297af76e5e5@nixpkgs.nixlore.dev>
In-Reply-To: <405123@nixpkgs.nixlore.dev>
References: <405123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405123/commits/c297af76e5e53daaf422130da6343b394e7df9af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/granian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index de15cffd2dd5..d6a036b1be5e 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -19,19 +19,19 @@
 
 buildPythonPackage rec {
   pname = "granian";
-  version = "2.2.5";
+  version = "2.2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     tag = "v${version}";
-    hash = "sha256-fToH8sKh0M75D9YuyqkMEqY+cQio1NUmYdk/TEGy3fk=";
+    hash = "sha256-CkqHIK4HZA1IvNyzMXuPzIt48y1q52f2xKTbQm+uKII=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ThH4sk3yLvR9bklosUhCbklkcbpLW/5I1ukBNxUyqr8=";
+    hash = "sha256-FGD59wVn8vJtFG+NLJzoTSXu5O6UyIr+lYpNygd9GW0=";
   };
 
   nativeBuildInputs = with rustPlatform; [
