From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] Fixed a bunch more shit
Date: Sat, 11 Jan 2025 17:30:25 +0000
Message-ID: <372991.patch.dafa2680c7ea@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/dafa2680c7eaf31c05e802db2c16340a326b9530
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 294bbdf6603e..a92e194c52fd 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -19,7 +19,7 @@ let
         for file in "$STORE_PATH"/*; do
           if [ -f "$file" ]; then
             filename=$(basename "$file")
-            ln -s "$filename" "$ACES64_DIR/$file"
+            ln -s $file $ACES64_DIR
 
             echo "$filename linked, DEBUG::: validating results."
 
