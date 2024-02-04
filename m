From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] treewide: remove MP2E from meta.maintainers lists
Date: Sun, 04 Feb 2024 20:46:24 +0000
Message-ID: <286363.patch.b3168b7c8bdd@nixpkgs.nixlore.dev>
In-Reply-To: <286363@nixpkgs.nixlore.dev>
References: <286363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286363/commits/b3168b7c8bdd0af1915b6da65abbe3d0eb662881
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because there is no activity in Nixpkgs registered since 2017.
The packages in this commit will be orphaned.
---
 pkgs/development/libraries/SDL2_mixer/default.nix       | 2 +-
 pkgs/development/libraries/SDL2_net/default.nix         | 2 +-
 pkgs/development/libraries/nv-codec-headers/10_x.nix    | 2 +-
 pkgs/development/libraries/nv-codec-headers/11_x.nix    | 2 +-
 pkgs/development/libraries/nv-codec-headers/12_x.nix    | 2 +-
 pkgs/development/libraries/nv-codec-headers/default.nix | 2 +-
 pkgs/games/doom-ports/chocolate-doom/default.nix        | 2 +-
 pkgs/games/doom-ports/dhewm3/default.nix                | 2 +-
 pkgs/games/doom-ports/doomseeker/default.nix            | 2 +-
 pkgs/games/doom-ports/eternity-engine/default.nix       | 2 +-
 pkgs/games/doom-ports/odamex/default.nix                | 2 +-
 11 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/SDL2_mixer/default.nix b/pkgs/development/libraries/SDL2_mixer/default.nix
index b412e22b8f0c..0a06f4c90abe 100644
--- a/pkgs/development/libraries/SDL2_mixer/default.nix
+++ b/pkgs/development/libraries/SDL2_mixer/default.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     description = "SDL multi-channel audio mixer library";
     platforms = platforms.unix;
     homepage = "https://github.com/libsdl-org/SDL_mixer";
-    maintainers = with maintainers; [ MP2E ];
+    maintainers = with maintainers; [ ];
     license = licenses.zlib;
   };
 }
diff --git a/pkgs/development/libraries/SDL2_net/default.nix b/pkgs/development/libraries/SDL2_net/default.nix
index b07d860cf0c3..1640c5e3b86b 100644
--- a/pkgs/development/libraries/SDL2_net/default.nix
+++ b/pkgs/development/libraries/SDL2_net/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "SDL multiplatform networking library";
     homepage = "https://www.libsdl.org/projects/SDL_net";
     license = licenses.zlib;
-    maintainers = with maintainers; [ MP2E ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/libraries/nv-codec-headers/10_x.nix b/pkgs/development/libraries/nv-codec-headers/10_x.nix
index b1fe1611301f..2d2dad5be25c 100644
--- a/pkgs/development/libraries/nv-codec-headers/10_x.nix
+++ b/pkgs/development/libraries/nv-codec-headers/10_x.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     description = "FFmpeg version of headers for NVENC";
     homepage = "https://ffmpeg.org/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.MP2E ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/nv-codec-headers/11_x.nix b/pkgs/development/libraries/nv-codec-headers/11_x.nix
index fba333ff6dbe..699aea53eb13 100644
--- a/pkgs/development/libraries/nv-codec-headers/11_x.nix
+++ b/pkgs/development/libraries/nv-codec-headers/11_x.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     description = "FFmpeg version of headers for NVENC";
     homepage = "https://git.videolan.org/?p=ffmpeg/nv-codec-headers.git";
     license = licenses.mit;
-    maintainers = with maintainers; [ MP2E ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/nv-codec-headers/12_x.nix b/pkgs/development/libraries/nv-codec-headers/12_x.nix
index dcbb34e33cdb..03519e59e712 100644
--- a/pkgs/development/libraries/nv-codec-headers/12_x.nix
+++ b/pkgs/development/libraries/nv-codec-headers/12_x.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     description = "FFmpeg version of headers for NVENC";
     homepage = "https://git.videolan.org/?p=ffmpeg/nv-codec-headers.git";
     license = licenses.mit;
-    maintainers = with maintainers; [ MP2E ];
+    maintainers = with maintainers; [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/nv-codec-headers/default.nix b/pkgs/development/libraries/nv-codec-headers/default.nix
index 9b8323e6c978..2138579d0e4b 100644
--- a/pkgs/development/libraries/nv-codec-headers/default.nix
+++ b/pkgs/development/libraries/nv-codec-headers/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     description = "FFmpeg version of headers for NVENC";
     homepage = "https://ffmpeg.org/";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.MP2E ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/games/doom-ports/chocolate-doom/default.nix b/pkgs/games/doom-ports/chocolate-doom/default.nix
index 30fe2010b022..4bd3944a4224 100644
--- a/pkgs/games/doom-ports/chocolate-doom/default.nix
+++ b/pkgs/games/doom-ports/chocolate-doom/default.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     hydraPlatforms = lib.platforms.linux; # darwin times out
-    maintainers = with lib.maintainers; [ MP2E ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/games/doom-ports/dhewm3/default.nix b/pkgs/games/doom-ports/dhewm3/default.nix
index 20e9f986f0c9..9e48a7568173 100644
--- a/pkgs/games/doom-ports/dhewm3/default.nix
+++ b/pkgs/games/doom-ports/dhewm3/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/dhewm/dhewm3";
     description = "Doom 3 port to SDL";
     license = lib.licenses.gpl3;
-    maintainers = with maintainers; [ MP2E ];
+    maintainers = with maintainers; [  ];
     platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/games/doom-ports/doomseeker/default.nix b/pkgs/games/doom-ports/doomseeker/default.nix
index 48ea1a0296cf..dd513dfc08e6 100644
--- a/pkgs/games/doom-ports/doomseeker/default.nix
+++ b/pkgs/games/doom-ports/doomseeker/default.nix
@@ -23,6 +23,6 @@ mkDerivation {
     description = "Multiplayer server browser for many Doom source ports";
     license = licenses.gpl2;
     platforms = platforms.unix;
-    maintainers = [ maintainers.MP2E ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/games/doom-ports/eternity-engine/default.nix b/pkgs/games/doom-ports/eternity-engine/default.nix
index cdff7fab1e12..5d5b8fbbc8c0 100644
--- a/pkgs/games/doom-ports/eternity-engine/default.nix
+++ b/pkgs/games/doom-ports/eternity-engine/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
     description = "New school Doom port by James Haley";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ MP2E ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
diff --git a/pkgs/games/doom-ports/odamex/default.nix b/pkgs/games/doom-ports/odamex/default.nix
index 5fc1b57be5dc..cc1862b0b371 100644
--- a/pkgs/games/doom-ports/odamex/default.nix
+++ b/pkgs/games/doom-ports/odamex/default.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation rec {
     description = "A client/server port for playing old-school Doom online";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ MP2E ];
+    maintainers = with lib.maintainers; [ ];
   };
 }
