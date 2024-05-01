From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] simutrans: add Makuru as maintainer
Date: Wed, 01 May 2024 23:52:14 +0000
Message-ID: <308395.patch.0185bf1532ef@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395/commits/0185bf1532ef180797bac27e290827ab9ff8fc0f
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simutrans/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simutrans/package.nix b/pkgs/by-name/si/simutrans/package.nix
index 085b88800a96..5dc7e54b380b 100644
--- a/pkgs/by-name/si/simutrans/package.nix
+++ b/pkgs/by-name/si/simutrans/package.nix
@@ -445,7 +445,10 @@ let
         artistic1
         gpl1Plus
       ];
-      maintainers = with lib.maintainers; [ sodiboo ];
+      maintainers = with lib.maintainers; [
+        sodiboo
+        Makuru
+      ];
       platforms = lib.platforms.linux; # TODO: ++ darwin;
     };
   };
