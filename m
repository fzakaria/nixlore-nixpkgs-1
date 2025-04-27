From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] freeciv_sdl2: add libx11
Date: Sun, 27 Apr 2025 02:34:29 +0000
Message-ID: <402189.patch.41989eb6079b@nixpkgs.nixlore.dev>
In-Reply-To: <402189@nixpkgs.nixlore.dev>
References: <402189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402189/commits/41989eb6079bd1f294e18fccd4a13a1e9b967aed
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freeciv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
index c0f7767bd5c1..60652af54a3a 100644
--- a/pkgs/games/freeciv/default.nix
+++ b/pkgs/games/freeciv/default.nix
@@ -18,6 +18,7 @@
   SDL2_image,
   SDL2_ttf,
   SDL2_gfx,
+  libX11,
   freetype,
   fluidsynth,
   sdl2Client ? false,
@@ -78,6 +79,7 @@ stdenv.mkDerivation rec {
       SDL2_image
       SDL2_ttf
       SDL2_gfx
+      libX11 # can be removed when https://github.com/freeciv/freeciv/commit/00a9d69fa38d8618893e1eaad2830abb395ef25b is tagged, likely in 3.2.0
       freetype
       fluidsynth
     ]
