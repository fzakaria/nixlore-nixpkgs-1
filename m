From: "caryoscelus" <caryoscelus@gmx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Fix merge typo
Date: Tue, 22 Oct 2024 11:14:27 +0000
Message-ID: <350460.patch.4ea324271c9a@nixpkgs.nixlore.dev>
In-Reply-To: <350460@nixpkgs.nixlore.dev>
References: <350460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350460/commits/4ea324271c9a62e3b2523ca9a8190f4ca05e3511
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/stable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
index 3a493b9f9c4d..9611692c2377 100644
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/stable.nix
@@ -13,7 +13,7 @@
 
 let
   common = callPackage ./common.nix {
-    inheri tiles debug useXdgDir;
+    inherit tiles debug useXdgDir;
     desktopFilePath = "$out/share/applications/org.cataclysmdda.CataclysmDDA.desktop";
   };
 
