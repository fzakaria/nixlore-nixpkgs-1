From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] astromenace: add fgaz to maintainers
Date: Fri, 31 May 2024 17:21:10 +0000
Message-ID: <316218.patch.9e5283f3604e@nixpkgs.nixlore.dev>
In-Reply-To: <316218@nixpkgs.nixlore.dev>
References: <316218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316218/commits/9e5283f3604e8602671a9139b491c40d2dbee812
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/astromenace/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/astromenace/default.nix b/pkgs/games/astromenace/default.nix
index 1967cf06351c..54fbf7a1c8b0 100644
--- a/pkgs/games/astromenace/default.nix
+++ b/pkgs/games/astromenace/default.nix
@@ -73,5 +73,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     mainProgram = "astromenace";
+    maintainers = with maintainers; [ fgaz ];
   };
 }
