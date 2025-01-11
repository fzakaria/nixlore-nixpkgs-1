From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] fixed syntax bullshit
Date: Sat, 11 Jan 2025 17:31:34 +0000
Message-ID: <372991.patch.86ea97bb095d@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/86ea97bb095d31cca840de71d5c35afd14b1032f
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 94420227e6e4..fc243ca63dcf 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -22,7 +22,7 @@ let
     echo "DEBUG::: Print libPath inherited by drv on realization."
     echo ${libPath}
 
-    echo "DEBUG::: Setting libPath for runtime enviroment.
+    echo "DEBUG::: Setting libPath for runtime enviroment."
     export LD_LIBRARY_PATH="${libPath}:$LD_LIBRARY_PATH"
     echo "DEBUG::: Print libPath: $LD_LIBRARY_PATH"
 
