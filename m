From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] SDL2_image: remove cpages from meta.maintainers
Date: Fri, 05 Jul 2024 14:40:56 +0000
Message-ID: <324837.patch.73d153bbc828@nixpkgs.nixlore.dev>
In-Reply-To: <324837@nixpkgs.nixlore.dev>
References: <324837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324837/commits/73d153bbc82855403d72dd07902262e3299e1e1f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_image/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index 8fa8e3fe449c..9d7914e8fb07 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/libsdl-org/SDL_image";
     license = lib.licenses.zlib;
     maintainers = lib.teams.sdl.members
-                 ++ (with lib.maintainers; [ cpages ]);
+                 ++ (with lib.maintainers; [ ]);
     platforms = lib.platforms.unix;
   };
 })
