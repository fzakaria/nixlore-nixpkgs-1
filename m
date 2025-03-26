From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] sdl2-compat: add grimmauld to maintainers
Date: Wed, 26 Mar 2025 12:44:00 +0000
Message-ID: <393386.patch.0c698e01753f@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386/commits/0c698e01753f4671a923e10dc47771bd583d5d5d
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl2-compat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index 0b28b9200e9e..091b6f222054 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -102,7 +102,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://libsdl.org";
     changelog = "https://github.com/libsdl-org/sdl2-compat/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ nadiaholmquist ];
+    maintainers = with lib.maintainers; [
+      nadiaholmquist
+      grimmauld
+    ];
     platforms = lib.platforms.all;
     pkgConfigModules = [ "sdl2_compat" ];
   };
