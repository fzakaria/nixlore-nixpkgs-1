From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] more maintainer shit
Date: Sat, 11 Jan 2025 17:31:40 +0000
Message-ID: <372991.patch.60f36786a0b0@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/60f36786a0b04471f7d3cd4dac2768d6e2ef48b9
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index b942d291ca03..4d8c9a943507 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -159,5 +159,6 @@ stdenv.mkDerivation rec {
     homepage = "https://warthunder.com/";
     description = "Military Vehicle PVP simulator, tanks, planes, warships. Report bugs with this nix pacakge as an issue on github @https://github.com/Mephist0phel3s/nixpkgs/issues";
     platforms = platforms.linux;
+    maintainers = with maintainers; [ Mephist0phel3s ];
   };
 }
