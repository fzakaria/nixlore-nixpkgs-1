From: "TsubakiDev" <i@tsubakidev.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdlauncher-carbon: 2.0.20 -> 2.0.22
Date: Fri, 24 Jan 2025 08:26:23 +0000
Message-ID: <376335.patch.17c37a6fd6bf@nixpkgs.nixlore.dev>
In-Reply-To: <376335@nixpkgs.nixlore.dev>
References: <376335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376335/commits/17c37a6fd6bf6ed83399809971d1974181568bb3
X-GitHub-Login: TsubakiDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdlauncher-carbon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index b76ff180ac76..2bf6074c25fb 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdlauncher-carbon";
-  version = "2.0.20";
+  version = "2.0.22";
 
   src = appimageTools.extract {
     inherit (finalAttrs) pname version;
     src = fetchurl {
       url = "https://cdn-raw.gdl.gg/launcher/GDLauncher__${finalAttrs.version}__linux__x64.AppImage";
-      hash = "sha256-tI9RU8qO3MHbImOGw2Wl1dksNbhqrYFyGemqms8aAio=";
+      hash = "sha256-b1d39cSuVJ17rx8vjlYlyIUvqkBbhCWXuq4Z96K1I3M=";
     };
   };
 
