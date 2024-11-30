From: "quinneden" <quinnyxboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ks: 0.4.0 -> 0.4.2
Date: Sat, 30 Nov 2024 18:20:29 +0000
Message-ID: <360515.patch.bac23e290d1d@nixpkgs.nixlore.dev>
In-Reply-To: <360515@nixpkgs.nixlore.dev>
References: <360515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360515/commits/bac23e290d1dad48b4cc2d8d84b9dddfca2d28f7
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ks/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ks/ks/package.nix b/pkgs/by-name/ks/ks/package.nix
index ab80aa2b6bc1..82929b588235 100644
--- a/pkgs/by-name/ks/ks/package.nix
+++ b/pkgs/by-name/ks/ks/package.nix
@@ -1,17 +1,18 @@
-{ stdenv
-, lib
-, fetchFromGitHub
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ks";
-  version = "0.4.0";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "loteoo";
     repo = "ks";
     rev = "${finalAttrs.version}";
-    hash = "sha256-jGo0u0wiwOc2n8x0rvDIg1suu6vJQ5UCfslYD5vUlyI=";
+    hash = "sha256-v05wqlG7Utq1b7ctvDY9MCdjHVVZZNNzuHaIBwuRjEE=";
   };
 
   installPhase = ''
