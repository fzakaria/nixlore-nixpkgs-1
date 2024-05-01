From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/49] guile-sdl: remove vyp
Date: Wed, 01 May 2024 22:02:42 +0000
Message-ID: <308379.patch.1388b97ed0fb@nixpkgs.nixlore.dev>
In-Reply-To: <308379@nixpkgs.nixlore.dev>
References: <308379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308379/commits/1388b97ed0fb5ea4814b254e85f5b268acbc0b47
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/290642.
---
 pkgs/by-name/gu/guile-sdl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guile-sdl/package.nix b/pkgs/by-name/gu/guile-sdl/package.nix
index c8c0085e92b8..83879b26f7db 100644
--- a/pkgs/by-name/gu/guile-sdl/package.nix
+++ b/pkgs/by-name/gu/guile-sdl/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Guile bindings for SDL";
     license = lib.licenses.gpl3Plus;
     maintainers = lib.teams.sdl.members
-                  ++ (with lib.maintainers; [ vyp ]);
+                  ++ (with lib.maintainers; [ ]);
     inherit (guile.meta) platforms;
   };
 })
