From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexgui: unstable-2023-1-7 -> 0.10-unstable-2024-11-03
Date: Sun, 03 Nov 2024 23:14:20 +0000
Message-ID: <353531.patch.682c661f1a14@nixpkgs.nixlore.dev>
In-Reply-To: <353531@nixpkgs.nixlore.dev>
References: <353531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353531/commits/682c661f1a1400c56b59ebf7d98887a742f3dc9f
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexgui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hexgui/package.nix b/pkgs/by-name/he/hexgui/package.nix
index 6fc66b870439..8265cacc3400 100644
--- a/pkgs/by-name/he/hexgui/package.nix
+++ b/pkgs/by-name/he/hexgui/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "hexgui";
-  version = "unstable-2023-1-7";
+  version = "0.10-unstable-2024-11-03";
 
   src = fetchFromGitHub {
     owner = "selinger";
     repo = "hexgui";
-    rev = "62f07ff51db0d4a945ad42f86167cc2f2ce65d90";
-    hash = "sha256-yEdZs9HUt3lcrdNO1OH8M8g71+2Ltf+v1RR1fKRDV0o=";
+    rev = "444408f4411a4f13cbd90ac670f1dd344d35a948";
+    hash = "sha256-W5klRwVsSlrSp3Pw5D4uknIRjaNMv+OTUtXXTmd6P3I=";
   };
 
   nativeBuildInputs = [ ant jdk makeWrapper ];
