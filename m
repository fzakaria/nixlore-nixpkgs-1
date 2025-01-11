From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] s
Date: Sat, 11 Jan 2025 17:31:38 +0000
Message-ID: <372991.patch.afa0db537bac@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/afa0db537bac31a18ad93200b3ef94e39bbea214
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 547d25f92540..3af310e19853 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -149,10 +149,6 @@ stdenv.mkDerivation rec {
     install -m755 -D launcher $out/bin
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
-    echo "INFO: Done, installing desktop entry."
-
-    install -m755 -D ${desktopItem}/share/applications/${name}.desktop $out/share/applications
-
     echo "INFO: Done"
 
   runHook postInstall
