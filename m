From: "fbettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Transmission: fixes bad argument.
Date: Thu, 31 Oct 2024 00:24:32 +0000
Message-ID: <352502.patch.c9b8df0729e1@nixpkgs.nixlore.dev>
In-Reply-To: <352502@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502/commits/c9b8df0729e1d34c3a564aba3ba5871841c0db36
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmission_4-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/transmission_4-bin/package.nix b/pkgs/by-name/tr/transmission_4-bin/package.nix
index f25b6b62609f..e4f517a56a02 100644
--- a/pkgs/by-name/tr/transmission_4-bin/package.nix
+++ b/pkgs/by-name/tr/transmission_4-bin/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  transmission,
+  transmission_4,
   fetchurl,
   _7zz,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta =
-    transmission.meta
+    transmission_4.meta
     // (with lib; {
       maintainers = with maintainers; [ fbettag ];
       platforms = platforms.darwin;
