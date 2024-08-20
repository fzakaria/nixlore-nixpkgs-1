From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thorium-browser: 120.0.6099.235 -> 126.0.6478.231
Date: Tue, 20 Aug 2024 19:12:57 +0000
Message-ID: <336138.patch.f1376b6895f8@nixpkgs.nixlore.dev>
In-Reply-To: <336138@nixpkgs.nixlore.dev>
References: <336138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336138/commits/f1376b6895f87f87505909107fe670b430f11720
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thorium-browser/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/th/thorium-browser/package.nix b/pkgs/by-name/th/thorium-browser/package.nix
index 15d3d687ce57..f95845339c4f 100644
--- a/pkgs/by-name/th/thorium-browser/package.nix
+++ b/pkgs/by-name/th/thorium-browser/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   autoPatchelfHook,
   dpkg,
-  wrapGAppsHook,
+  wrapGAppsHook4,
   alsa-lib,
   at-spi2-atk,
   at-spi2-core,
@@ -41,7 +41,7 @@
   systemd,
   udev,
   _7zz,
-  vaapiVdpau,
+  libva-vdpau-driver,
   vulkan-loader,
   wayland,
   wget,
@@ -51,17 +51,17 @@
 }:
 stdenv.mkDerivation rec {
   pname = "thorium-browser";
-  version = "120.0.6099.235";
+  version = "126.0.6478.231";
 
   src = fetchurl {
-    url = "https://github.com/Alex313031/thorium/releases/download/M${version}/thorium-browser_${version}_amd64.deb";
-    hash = "sha256-UQqYXlkjXuZ3Vkcie0SNp4AMnBjemavW2G7dKGTxVAc=";
+    url = "https://github.com/Alex313031/thorium/releases/download/M${version}/thorium-browser_${version}_SSE3.deb";
+    hash = "sha256-Xc6jw1CLn+a0mQ2GYyVPajM6Wk/gZEqfhs7KWldESic=";
   };
 
   nativeBuildInputs = [
     autoPatchelfHook
     dpkg
-    wrapGAppsHook
+    wrapGAppsHook4
     qt6.wrapQtAppsHook
   ];
 
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     speechd
     udev
     _7zz
-    vaapiVdpau
+    libva-vdpau-driver
     vulkan-loader
     wayland
     wget
