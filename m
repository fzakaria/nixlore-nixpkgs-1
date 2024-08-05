From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrct2: 0.4.13 -> 0.4.14
Date: Mon, 05 Aug 2024 20:26:08 +0000
Message-ID: <332559.patch.08a7a9aaddbf@nixpkgs.nixlore.dev>
In-Reply-To: <332559@nixpkgs.nixlore.dev>
References: <332559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332559/commits/08a7a9aaddbf6ab879ca7eefb2ee424758bb8290
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenRCT2/OpenRCT2/releases/tag/v0.4.14
---
 pkgs/games/openrct2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
index 0f97051e141d..5ed0f6da3663 100644
--- a/pkgs/games/openrct2/default.nix
+++ b/pkgs/games/openrct2/default.nix
@@ -29,20 +29,20 @@
 }:
 
 let
-  openrct2-version = "0.4.13";
+  openrct2-version = "0.4.14";
 
   # Those versions MUST match the pinned versions within the CMakeLists.txt
   # file. The REPLAYS repository from the CMakeLists.txt is not necessary.
   objects-version = "1.4.7";
   openmsx-version = "1.6";
   opensfx-version = "1.0.5";
-  title-sequences-version = "0.4.6";
+  title-sequences-version = "0.4.14";
 
   openrct2-src = fetchFromGitHub {
     owner = "OpenRCT2";
     repo = "OpenRCT2";
     rev = "v${openrct2-version}";
-    hash = "sha256-MwpxZdYib4uEP9T9ImczrHp/UHYhR/je5BvS5XwXnqQ=";
+    hash = "sha256-d02LXcqoB6lDGdd82IrHi0Br8rjAFpRgQ86344XUeCA=";
   };
 
   objects-src = fetchFromGitHub {
@@ -70,7 +70,7 @@ let
     owner = "OpenRCT2";
     repo = "title-sequences";
     rev = "v${title-sequences-version}";
-    hash = "sha256-HWp2ecClNM/7O3oaydVipOnEsYNP/bZnZFS+SDidPi0=";
+    hash = "sha256-ier7sBYJjBIvKVxfaCelJPZ+oF9NEshvR2k/X9JpP+0=";
   };
 in
 stdenv.mkDerivation {
