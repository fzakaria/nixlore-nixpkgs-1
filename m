From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] SDL2_image: remove cpages from meta.maintainers
Date: Wed, 08 May 2024 05:00:02 +0000
Message-ID: <310017.patch.2ba279a21df3@nixpkgs.nixlore.dev>
In-Reply-To: <310017@nixpkgs.nixlore.dev>
References: <310017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310017/commits/2ba279a21df3e37347305327fc003854eb9def73
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_image/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index 38c28ab36dc9..9ff538bab8c8 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/libsdl-org/SDL_image";
     license = lib.licenses.zlib;
     maintainers = lib.teams.sdl.members
-                 ++ (with lib.maintainers; [ cpages ]);
+                 ++ (with lib.maintainers; [ ]);
     platforms = lib.platforms.unix;
   };
 })
