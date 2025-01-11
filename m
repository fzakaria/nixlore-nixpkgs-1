From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] s
Date: Sat, 11 Jan 2025 17:30:32 +0000
Message-ID: <372991.patch.fe97cf71a8c4@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/fe97cf71a8c43087d8a400a11e740cd3f7f1f874
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 5913c5ece7a7..186dcd8ebe48 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -113,7 +113,7 @@ desktopItem = makeDesktopItem rec {
   icon = "launcher.ico";
   desktopName = "War Thunder";
   terminal = true;
-  categories = [ "Game" ];
+  categories = [ "Games" ];
 };
 
 
