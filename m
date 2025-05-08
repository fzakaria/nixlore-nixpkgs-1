From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_gpaste:_45.2_=E2=86=92_45.3?=
Date: Thu, 08 May 2025 11:52:14 +0000
Message-ID: <405209.patch.9c044f57c797@nixpkgs.nixlore.dev>
In-Reply-To: <405209@nixpkgs.nixlore.dev>
References: <405209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405209/commits/9c044f57c79765729582f1e7dccb6a4ca52f7e07
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds GNOME 48 support.

https://www.imagination-land.org/posts/2025-04-14-gpaste-45.3-released.html
https://github.com/Keruspe/GPaste/compare/v45.2...v45.3
---
 pkgs/by-name/gp/gpaste/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix
index ac08b9de1a56..97c4cefacaac 100644
--- a/pkgs/by-name/gp/gpaste/package.nix
+++ b/pkgs/by-name/gp/gpaste/package.nix
@@ -19,12 +19,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "45.2";
   pname = "gpaste";
+  version = "45.3";
 
   src = fetchurl {
     url = "https://www.imagination-land.org/files/gpaste/GPaste-${finalAttrs.version}.tar.xz";
-    hash = "sha256-2WC0FGPQisY3YH4EgJcR/Re69fJznUD1KlCGljivyEE=";
+    hash = "sha256-UU8pw7bqEwg2Vh7S6GTx8swI/2IhlwjQgkGNZCzoMwc=";
   };
 
   patches = [
