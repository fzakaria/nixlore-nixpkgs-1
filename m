From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gamemode: add mainProgram
Date: Fri, 08 Dec 2023 15:58:42 +0000
Message-ID: <272943.patch.cd034f4711f8@nixpkgs.nixlore.dev>
In-Reply-To: <272943@nixpkgs.nixlore.dev>
References: <272943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272943/commits/cd034f4711f8b164352a773d5c99589a026c290a
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/gamemode/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
index 4fc7d9e54f91..84d856c49ff5 100644
--- a/pkgs/tools/games/gamemode/default.nix
+++ b/pkgs/tools/games/gamemode/default.nix
@@ -106,5 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.bsd3;
     maintainers = with maintainers; [ kira-bruneau ];
     platforms = platforms.linux;
+    mainProgram = "gamemoderun"; # Requires NixOS module to run
   };
 })
