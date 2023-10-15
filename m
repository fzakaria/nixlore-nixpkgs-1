From: "ingenieroariel" <ingenieroairel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Remove dependency on espeak for arcan because it is optional and breaks aarch64-darwin
Date: Sun, 15 Oct 2023 20:39:18 +0000
Message-ID: <261273.patch.8907bc863f33@nixpkgs.nixlore.dev>
In-Reply-To: <261273@nixpkgs.nixlore.dev>
References: <261273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261273/commits/8907bc863f33bfa19ee4d61224546529e5adc437
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/arcan/arcan/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
index 71b3c353a591..9fb3e9c8c7db 100644
--- a/pkgs/desktops/arcan/arcan/default.nix
+++ b/pkgs/desktops/arcan/arcan/default.nix
@@ -4,7 +4,6 @@
 , fetchgit
 , SDL2
 , cmake
-, espeak
 , ffmpeg
 , file
 , freetype
@@ -77,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    espeak
     ffmpeg
     file
     freetype
