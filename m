From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] s
Date: Sat, 11 Jan 2025 17:30:44 +0000
Message-ID: <372991.patch.590b888377a3@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/590b888377a3cd7c4a8d9f079b47cc98aa93a901
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 5f6b49df565d..5b84d00b3490 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -42,7 +42,7 @@ let
     echo "DEBUG::: Changing root directory to $ACES64_DIR"
     echo "DEBUG::: Where the fuck am i. $PWD"
 
-    bash "$ACES64_DIR/launcher"
+    exec "$ACES64_DIR/launcher"
     '';}; in
 stdenv.mkDerivation rec {
   name = "WarThunder";
