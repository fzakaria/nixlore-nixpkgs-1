From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] s
Date: Sat, 11 Jan 2025 17:30:34 +0000
Message-ID: <372991.patch.e41b90d3c560@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/e41b90d3c5607d0c149bff06d5008beb6334ce0b
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index d55ecb96250c..8aaf50df06a2 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -8,6 +8,8 @@ let
 
     echo "DEBUG::: STORE_PATH = $STORE_PATH"
 
+    cd $STORE_PATH
+
     echo "Check for home directory, create if not present."
 
     if [ ! -d "$ACES64_DIR" ]; then
