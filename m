From: "Mia Jasmin Bautista Sanchez" <mail@pyrolagus.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Remove pyrolagus as maintainer from nixpkgs.
Date: Sat, 21 Dec 2024 10:23:22 +0000
Message-ID: <367061.patch.a60566cef599@nixpkgs.nixlore.dev>
In-Reply-To: <367061@nixpkgs.nixlore.dev>
References: <367061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367061/commits/a60566cef599a8bbc97c82ae384fc1b05c87b90c
X-GitHub-Login: PyroLagus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minetest/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
index de566217b1ba..b783765df88b 100644
--- a/pkgs/games/minetest/default.nix
+++ b/pkgs/games/minetest/default.nix
@@ -144,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Infinite-world block sandbox game";
     license = licenses.lgpl21Plus;
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ pyrolagus fpletz fgaz ];
+    maintainers = with maintainers; [ fpletz fgaz ];
     mainProgram = if buildClient then "minetest" else "minetestserver";
   };
 })
