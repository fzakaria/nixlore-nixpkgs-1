From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] s
Date: Sat, 11 Jan 2025 17:30:27 +0000
Message-ID: <372991.patch.206a6a321142@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/206a6a321142ffcb086726f22fba46a880e1b29f
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 25cd89c8054b..996e4d4e011a 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -106,8 +106,8 @@ stdenv.mkDerivation rec {
 
 desktopItem = makeDesktopItem rec {
   name = "War Thunder";
-  exec = "acesx86_64";
-  icon = "launcher.ico";
+  exec = "$HOME/.aces64/acesx86_64";
+  icon = "${pkgs.WarThunder}/launcher.ico";
   desktopName = "War Thunder";
   terminal = true;
   categories = [ "Game" ];
