From: "Yohann Boniface" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leocad: remove "hetraeus" form maintainers
Date: Sat, 12 Apr 2025 00:58:36 +0000
Message-ID: <398046.patch.7ad8349ecd8f@nixpkgs.nixlore.dev>
In-Reply-To: <398046@nixpkgs.nixlore.dev>
References: <398046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398046/commits/7ad8349ecd8fe0075529514627a7094e7fedaa31
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/leocad/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/graphics/leocad/default.nix b/pkgs/applications/graphics/leocad/default.nix
index d9146852744d..49ee98e95d8f 100644
--- a/pkgs/applications/graphics/leocad/default.nix
+++ b/pkgs/applications/graphics/leocad/default.nix
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       peterhoeg
-      hetraeus
     ];
     platforms = lib.platforms.linux;
   };
