From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/49] SDL2_gfx: remove cpages
Date: Wed, 01 May 2024 22:02:41 +0000
Message-ID: <308379.patch.7ce57cada26a@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379/commits/7ce57cada26a1454179c37998856e1d702a6ef2b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/290642.
---
 pkgs/by-name/sd/SDL2_gfx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL2_gfx/package.nix b/pkgs/by-name/sd/SDL2_gfx/package.nix
index 7c0b5caa68aa..d74d859fefcb 100644
--- a/pkgs/by-name/sd/SDL2_gfx/package.nix
+++ b/pkgs/by-name/sd/SDL2_gfx/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.zlib;
     maintainers = lib.teams.sdl.members
-                  ++ (with lib.maintainers; [ cpages ]);
+                  ++ (with lib.maintainers; [ ]);
     pkgConfigModules = [ "SDL2_gfx" ];
     inherit (SDL2.meta) platforms;
   };
