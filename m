From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] SDL_compat: "update" maintainers (by including sdl team)
Date: Mon, 02 Sep 2024 21:56:45 +0000
Message-ID: <339116.patch.a31b65c4caee@nixpkgs.nixlore.dev>
In-Reply-To: <339116@nixpkgs.nixlore.dev>
References: <339116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339116/commits/a31b65c4caee9bde123f0ffa08270bf9ecc96472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_compat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
index 3da140fb28a7..c11352edab7b 100644
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.libsdl.org/";
     license = lib.licenses.zlib;
     mainProgram = "sdl-config";
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = lib.teams.sdl.members ++ (with lib.maintainers; [ peterhoeg ]);
     platforms = lib.platforms.all;
   };
 }
