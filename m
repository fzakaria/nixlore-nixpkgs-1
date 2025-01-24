From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appimageTools: drop SDL1 from fhs environment
Date: Fri, 24 Jan 2025 12:28:33 +0000
Message-ID: <376376.patch.00130be6fd3d@nixpkgs.nixlore.dev>
In-Reply-To: <376376@nixpkgs.nixlore.dev>
References: <376376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376376/commits/00130be6fd3dfdc1715f64293251b7837d8c4688
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 24f1524bad11..ac01b2558c1d 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -156,7 +156,6 @@ rec {
       libuuid
       libogg
       libvorbis
-      SDL
       SDL2_image
       glew110
       openssl
@@ -179,9 +178,6 @@ rec {
       libtiff
       pixman
       speex
-      SDL_image
-      SDL_ttf
-      SDL_mixer
       SDL2_ttf
       SDL2_mixer
       libappindicator-gtk2
