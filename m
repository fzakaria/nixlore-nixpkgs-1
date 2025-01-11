From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] m
Date: Sat, 11 Jan 2025 17:30:26 +0000
Message-ID: <372991.patch.cf08bee4bd12@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/cf08bee4bd12921d71d65abc478a7029b0600410
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index a92e194c52fd..25cd89c8054b 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -109,6 +109,7 @@ desktopItem = makeDesktopItem rec {
   exec = "acesx86_64";
   icon = "launcher.ico";
   desktopName = "War Thunder";
+  terminal = true;
   categories = [ "Game" ];
 };
 
