From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] S
Date: Sat, 11 Jan 2025 17:31:13 +0000
Message-ID: <372991.patch.b3c7dfefeda9@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/b3c7dfefeda98943b1a1bb486133a1ef47a966d7
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 28079d9c0033..9b8b0ba8e2c8 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,9 +7,8 @@ let
 
   text = ''
     #!/bin/bash
-    get_store_path() {dirname "$(dirname "$(readlink -f "$(which launcher)")")";}
-    export STORE_PATH=$(get_store_path)
 
+    STORE_PATH=$(dirname "$(dirname "$(readlink -f "$(which launcher)")")")
 
     echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
