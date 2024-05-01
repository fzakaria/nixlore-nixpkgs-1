From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/49] SDL_mixer: remove lovek323
Date: Wed, 01 May 2024 22:02:39 +0000
Message-ID: <308379.patch.d55409b9303c@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379/commits/d55409b9303c0265729e98531f9000fa2ed2c20b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/290642.
---
 pkgs/by-name/sd/SDL_mixer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL_mixer/package.nix b/pkgs/by-name/sd/SDL_mixer/package.nix
index 4469afcf62f2..470bd5559d7c 100644
--- a/pkgs/by-name/sd/SDL_mixer/package.nix
+++ b/pkgs/by-name/sd/SDL_mixer/package.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SDL multi-channel audio mixer library";
     homepage = "http://www.libsdl.org/projects/SDL_mixer/";
     maintainers = lib.teams.sdl.members
-                  ++ (with lib.maintainers; [ lovek323 ]);
+                  ++ (with lib.maintainers; [ ]);
     license = lib.licenses.zlib;
     inherit (SDL.meta) platforms;
   };
