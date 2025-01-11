From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] a
Date: Sat, 11 Jan 2025 17:30:41 +0000
Message-ID: <372991.patch.b500de9d7b76@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/b500de9d7b7680d55c9527e814a92f9c35808fb9
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 32c6eb7392be..aed6710dec9d 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -42,7 +42,7 @@ let
     echo "DEBUG::: Changing root directory to $ACES64_DIR"
     echo "DEBUG::: Where the fuck am i. $PWD"
 
-    bash  -c '$ACES64_DIR/launcher'
+    bash "$ACES64_DIR/launcher"
     '';}; in
 stdenv.mkDerivation rec {
   name = "WarThunder";
