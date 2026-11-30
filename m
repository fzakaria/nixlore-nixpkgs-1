From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.e2b: 2.64.0 -> 2.67.0
Date: Mon, 30 Nov 2026 16:19:36 +0000
Message-ID: <595649.patch.107d6c99e3ec@nixpkgs.nixlore.dev>
In-Reply-To: <595649@nixpkgs.nixlore.dev>
References: <595649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595649/commits/107d6c99e3ecdc8959bb0fd356a2d4fba67de6d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/e2b/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/e2b/default.nix b/pkgs/development/python-modules/e2b/default.nix
index 6c05db2696f3..42bad005e34d 100644
--- a/pkgs/development/python-modules/e2b/default.nix
+++ b/pkgs/development/python-modules/e2b/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "e2b";
-  version = "2.64.0";
+  version = "2.67.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "e2b-dev";
     repo = "E2B";
     tag = "@e2b/python-sdk@${finalAttrs.version}";
-    hash = "sha256-JgC2QBL9CE6qH1xfNpdJuBsPeGOEU1C4pUBMB1Xvlaw=";
+    hash = "sha256-wMi3Jh40m9E8lj9HZeVZtB+RP8JJLaXzgXYYtTlJysA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python-sdk";
