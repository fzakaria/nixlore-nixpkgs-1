From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] sdl: fix comment
Date: Sun, 24 Mar 2024 06:37:00 +0000
Message-ID: <298548.patch.d084853edd67@nixpkgs.nixlore.dev>
In-Reply-To: <298548@nixpkgs.nixlore.dev>
References: <298548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298548/commits/d084853edd672751d35dbd0b44e1222d63c130b1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some `sdl2` related packages have split outputs but not `sdl`
---
 pkgs/development/libraries/SDL/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL/setup-hook.sh b/pkgs/development/libraries/SDL/setup-hook.sh
index df5ef1bc7e97..54a9b3e8bfab 100644
--- a/pkgs/development/libraries/SDL/setup-hook.sh
+++ b/pkgs/development/libraries/SDL/setup-hook.sh
@@ -5,7 +5,7 @@ addSDLPath () {
     # will contain "include/SDL/" and "lib/" directories.
     #
     # However the SDL_LIB_PATH is consumed by SDL itself and serves to locate
-    # libraries like SDL2_mixer, SDL2_image, etc which are not split-package
+    # libraries like SDL_mixer, SDL_image, etc which are not split-package
     # so the check above will only trigger on them.
     if [ -e "$1/lib" ]; then
       export SDL_LIB_PATH="${SDL_LIB_PATH-}${SDL_LIB_PATH:+ }-L$1/lib"
