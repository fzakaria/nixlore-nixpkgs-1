From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninja_1_11: 1.11.1 -> 1.13.2
Date: Fri, 08 Nov 2024 14:37:41 +0000
Message-ID: <354504.patch.bb5ade380dd4@nixpkgs.nixlore.dev>
In-Reply-To: <354504@nixpkgs.nixlore.dev>
References: <354504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354504/commits/bb5ade380dd481f279ed7acaf33b75ac3e3bd150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/ninja/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index b2d143cbc63d..73da66988ab0 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ninja";
   version =
     {
-      "1.11" = "1.11.1";
+      "1.11" = "1.13.2";
       latest = "1.13.1";
     }
     .${ninjaRelease};
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash =
       {
         # TODO: Remove Ninja 1.11 as soon as possible.
-        "1.11" = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
+        "1.11" = "sha256-D9HsIjv8EJ1qAdXFAKy260K77cCvopgQ2Fx6uXpt6VI=";
         latest = "sha256-GhAF5wUT19E02ZekW+ywsCMVGYrt56hES+MHCH4lNG4=";
       }
       .${ninjaRelease} or (throw "Unsupported Ninja release: ${ninjaRelease}");
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preBuild
 
     # for list of env vars
-    # see https://github.com/ninja-build/ninja/blob/v1.11.1/configure.py#L264
+    # see https://github.com/ninja-build/ninja/blob/v1.13.2/configure.py#L264
     CXX="$CXX_FOR_BUILD" \
     AR="$AR_FOR_BUILD" \
     CFLAGS="$CFLAGS_FOR_BUILD" \
