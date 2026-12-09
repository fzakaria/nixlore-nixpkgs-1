From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/35] xdg-desktop-portal-cosmic: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:49 +0000
Message-ID: <599787.patch.1cb600316c20@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/1cb600316c2036f8673688cbf72b796d423447d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112049.hU-qlf8gchZlH9rMxmL3zJYddwdoHwl3ALqVOsK4ufQ@z>

Diff: https://github.com/pop-os/xdg-desktop-portal-cosmic/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit 7a0cf7fc6ffc5ba7a5d65d5c84b6317045a6a2af)
---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index 19fd271fefeb..54fc516cf825 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -14,23 +14,24 @@
   gst_all_1,
   cosmic-wallpapers,
   nix-update-script,
+  xdg-desktop-portal,
   nixosTests,
   enableHardwareAcceleration ? false,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xdg-desktop-portal-cosmic";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "xdg-desktop-portal-cosmic";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-UVrfUbUJ7wog8EkTrROKQaVeJkkhqLmKy8CT1NW+g/M=";
+    hash = "sha256-GP9IQ5U1qdLt8UJTO4F4cCwcYGS7qDCfVlfN55agzq4=";
   };
 
-  cargoHash = "sha256-/ftXuX3N1wwmhSCmpJd2Ei/quH5AucOKsTbGGI4NQx8=";
+  cargoHash = "sha256-WaPa5at4IYjXa2ti4ni4kmbK8SCF59KOPsXz6RFLEJ4=";
 
   separateDebugInfo = true;
 
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     libgbm
     pipewire
+    xdg-desktop-portal
     zstd
   ];
 
