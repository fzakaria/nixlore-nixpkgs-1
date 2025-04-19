From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sdl3-image: remove uses of 'with'
Date: Sat, 19 Apr 2025 13:44:47 +0000
Message-ID: <400078.patch.3911159486aa@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078/commits/3911159486aa5b00d214232a36c6a2cd24f3b9a2
X-GitHub-Login: evysgarden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-image/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index f2b7cfd054c9..eb50102c9641 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SDL image library";
     homepage = "https://github.com/libsdl-org/SDL_image";
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ evythedemon ];
+    maintainers = [ lib.maintainers.evythedemon ];
     inherit (sdl3.meta) platforms;
   };
 })
