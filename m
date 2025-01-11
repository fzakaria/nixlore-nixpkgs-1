From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] s
Date: Sat, 11 Jan 2025 17:30:35 +0000
Message-ID: <372991.patch.9a3e78d1e196@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/9a3e78d1e1966391e6a5bad7fca557596b95db6a
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 8aaf50df06a2..5d1fb34c7097 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -21,7 +21,7 @@ let
         for file in "$STORE_PATH"/*; do
           if [ -f "$file" ]; then
             filename=$(basename "$file")
-            ln -s $file $ACES64_DIR
+            ln -s $file/$ACES64_DIR
 
             echo "$filename linked, DEBUG::: validating results."
 
