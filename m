From: "goatastronaut0212" <goatastronaut0212@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.15.8 -> 4.15.9-patch1
Date: Sat, 08 Feb 2025 00:58:31 +0000
Message-ID: <380247.patch.c28495a152a3@nixpkgs.nixlore.dev>
In-Reply-To: <380247@nixpkgs.nixlore.dev>
References: <380247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380247/commits/c28495a152a3bac20bf4110bb2f1cf72ff6cbc73
X-GitHub-Login: goatastronaut0212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 39b11f9620de..17ddf1fd0f06 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -11,7 +11,7 @@
   libXxf86vm,
 }:
 let
-  version = "4.15.8";
+  version = "4.15.9-patch1";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-Ytov2n7XieMQtc0C0uvMzpamLHhhTEtkKSfoU88Mlaw=";
+    hash = "sha256-HozoaTAKS/pO/xFLCoXUvrvEEd85oMMxkZ6fFDgSfvQ=";
   };
 
   dontUnpack = true;
