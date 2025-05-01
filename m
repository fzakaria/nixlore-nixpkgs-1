From: "Merleur l'enchantin" <le.neko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwig-studio: fix missing lcms dependency
Date: Thu, 01 May 2025 18:44:03 +0000
Message-ID: <403389.patch.ca8ccdb5f20d@nixpkgs.nixlore.dev>
In-Reply-To: <403389@nixpkgs.nixlore.dev>
References: <403389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403389/commits/ca8ccdb5f20dfc080a87d7b92a5fb4ee0cf3248c
X-GitHub-Login: leNEKO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index a7eafdf1d201..b4918bcd7eb6 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -11,6 +11,7 @@
   glib,
   gtk3,
   harfbuzz,
+  lcms,
   lib,
   libglvnd,
   libjack2,
@@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     harfbuzz
+    lcms
     libglvnd
     libjack2
     # libjpeg8 is required for converting jpeg's to colour palettes
