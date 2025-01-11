From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] s
Date: Sat, 11 Jan 2025 17:31:01 +0000
Message-ID: <372991.patch.1443c618671f@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/1443c618671f0f6547bdeb165d82578025c6ddb8
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index dec4d63dbaa1..42fcec8c825a 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,7 +7,7 @@ let
 
   text = ''
     #!/bin/bash
-    export "STORE_PATH"="$(dirname "$(readlink -f "$(which store_path.sg)")")"
+    export "STORE_PATH"="$(dirname "$(readlink -f "$(which store_path.sh)")")"
     echo "$STORE_PATH"
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
     echo "Check for home directory, create if not present."
