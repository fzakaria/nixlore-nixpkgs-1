From: "esthromeris" <esthromeris@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fallout-ce: remove TheBrainScrambler as maintainer
Date: Fri, 02 Aug 2024 11:57:57 +0000
Message-ID: <331752.patch.9f6e9449fca3@nixpkgs.nixlore.dev>
In-Reply-To: <331752@nixpkgs.nixlore.dev>
References: <331752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331752/commits/9f6e9449fca3a7f5a5775eb6db6711431f1114e8
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/fallout-ce/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/fallout-ce/build.nix b/pkgs/games/fallout-ce/build.nix
index c220895db08c..58305487d7c1 100644
--- a/pkgs/games/fallout-ce/build.nix
+++ b/pkgs/games/fallout-ce/build.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     license = licenses.sustainableUse;
-    maintainers = with maintainers; [ hughobrien TheBrainScrambler ];
+    maintainers = with maintainers; [ hughobrien ];
     platforms = platforms.linux;
   } // extraMeta;
 }
