From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] syntax
Date: Sat, 11 Jan 2025 17:31:35 +0000
Message-ID: <372991.patch.190f2711884f@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/190f2711884ff6ca3af856a01843d1a9493d4fe4
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index fc243ca63dcf..387689b7e594 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -18,7 +18,7 @@ let
     echo "Check for home directory, create if not present."
     export ACES64_DIR=$HOME/.aces64/War-Thunder-086d99e/
     echo "DEBUG::: Print LD env variables prior to setting them."
-    echo $LD_LIBRARY_PATH
+    echo "$LD_LIBRARY_PATH"
     echo "DEBUG::: Print libPath inherited by drv on realization."
     echo ${libPath}
 
