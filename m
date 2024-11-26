From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mediainfo-gui: Fix missing GSettings schemas
Date: Tue, 26 Nov 2024 18:53:51 +0000
Message-ID: <359367.patch.27680307b99c@nixpkgs.nixlore.dev>
In-Reply-To: <359367@nixpkgs.nixlore.dev>
References: <359367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359367/commits/27680307b99c5de08da6d058fedc03b96e8f4d73
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediainfo-gui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/mediainfo-gui/package.nix b/pkgs/by-name/me/mediainfo-gui/package.nix
index 2a4b05524d0c..cb4f5a8b0100 100644
--- a/pkgs/by-name/me/mediainfo-gui/package.nix
+++ b/pkgs/by-name/me/mediainfo-gui/package.nix
@@ -10,6 +10,7 @@
   libSM,
   imagemagick,
   darwin,
+  wrapGAppsHook3,
 }:
 
 let
@@ -27,6 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
