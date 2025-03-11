From: "guylamar2006" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nestopia-ue: 1.5.2 -> 1.6.0
Date: Tue, 11 Mar 2025 15:29:56 +0000
Message-ID: <389007.patch.98e6e17ea69a@nixpkgs.nixlore.dev>
In-Reply-To: <389007@nixpkgs.nixlore.dev>
References: <389007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389007/commits/98e6e17ea69a75bb6eabd0e7c8bf1b1a0c658be2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update package.nix
---
 pkgs/by-name/ne/nestopia-ue/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nestopia-ue/package.nix b/pkgs/by-name/ne/nestopia-ue/package.nix
index 75798e3d18c4..ede0fc010cc6 100644
--- a/pkgs/by-name/ne/nestopia-ue/package.nix
+++ b/pkgs/by-name/ne/nestopia-ue/package.nix
@@ -13,6 +13,7 @@
   libepoxy,
   makeWrapper,
   pkg-config,
+  libsamplerate,
   stdenv,
   unzip,
   wrapGAppsHook3,
@@ -21,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nestopia";
-  version = "1.52.1";
+  version = "1.53.0";
 
   src = fetchFromGitHub {
     owner = "0ldsk00l";
     repo = "nestopia";
     rev = finalAttrs.version;
-    hash = "sha256-r8Z0Ejf5vWcdvxkUkUKJtipQIRoiwoRj0Bx06Gnxd08=";
+    hash = "sha256-C2uiC8zlleXQlThrRETJa9vu++mJy1ySJKAkgu5zuxc=";
   };
 
   buildInputs = [
@@ -41,6 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     libao
     xdg-utils
+    libsamplerate
   ];
 
   nativeBuildInputs = [
