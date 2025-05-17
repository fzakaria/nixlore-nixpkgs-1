From: "Daniel Wang" <i@tsubakidev.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] gdlauncher-carbon: 2.0.22 -> 2.0.24 (#390280)
Date: Sat, 17 May 2025 13:32:30 +0000
Message-ID: <407958.patch.8e918166c218@nixpkgs.nixlore.dev>
In-Reply-To: <407958@nixpkgs.nixlore.dev>
References: <407958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407958/commits/8e918166c21857bd2fd71bfbe81ca14a52f3fe7b
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdlauncher-carbon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index 2bf6074c25fb..800a799b40fc 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdlauncher-carbon";
-  version = "2.0.22";
+  version = "2.0.24";
 
   src = appimageTools.extract {
     inherit (finalAttrs) pname version;
     src = fetchurl {
       url = "https://cdn-raw.gdl.gg/launcher/GDLauncher__${finalAttrs.version}__linux__x64.AppImage";
-      hash = "sha256-b1d39cSuVJ17rx8vjlYlyIUvqkBbhCWXuq4Z96K1I3M=";
+      hash = "sha256-d5ZvWSLA/7mY0540TDLMW9qmEFA5xC6Zd83IWakOmGo=";
     };
   };
 
