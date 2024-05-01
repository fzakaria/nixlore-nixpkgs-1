From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] simutrans: add sodiboo as maintainer
Date: Wed, 01 May 2024 23:51:58 +0000
Message-ID: <308395.patch.e7a2d87a9c0c@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/e7a2d87a9c0c000acd2bbfb4a1d42eafa6957e44
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index b4a01db9642f..1df098fd6935 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -207,7 +207,7 @@ let
         artistic1
         gpl1Plus
       ];
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ sodiboo ];
       platforms = lib.platforms.linux; # TODO: ++ darwin;
     };
   };
