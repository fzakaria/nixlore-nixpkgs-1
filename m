From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.txtai: 7.2.0 -> 7.3.0
Date: Thu, 25 Jul 2024 11:25:14 +0000
Message-ID: <329876.patch.e8cea01d7e09@nixpkgs.nixlore.dev>
In-Reply-To: <329876@nixpkgs.nixlore.dev>
References: <329876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329876/commits/e8cea01d7e091c2ec57400ff1c980872c6cc5c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txtai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
index b2b9704d5425..c9be16e2eba4 100644
--- a/pkgs/development/python-modules/txtai/default.nix
+++ b/pkgs/development/python-modules/txtai/default.nix
@@ -53,7 +53,7 @@
   pythonAtLeast,
 }:
 let
-  version = "7.2.0";
+  version = "7.3.0";
   api = [
     aiohttp
     fastapi
@@ -155,7 +155,7 @@ buildPythonPackage {
     owner = "neuml";
     repo = "txtai";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2d31wzUz0/FcrejDIog2EI4BXgjd7XXpN4tRXpLk5DI=";
+    hash = "sha256-tnM6ye0Sxh8P2bm3awE72GvXEY0gXX1Sv+wPr77wRGU=";
   };
 
 
