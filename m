From: "viitorags" <vitorgabriels1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pokemon-colorscripts: Update to commit more recent
Date: Fri, 30 May 2025 20:52:06 +0000
Message-ID: <412473.patch.ebb77f515451@nixpkgs.nixlore.dev>
In-Reply-To: <412473@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473/commits/ebb77f51545170a42b0b5a522ce0959c1966f210
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemon-colorscripts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
index be2454e764dd..7fd32e96950c 100644
--- a/pkgs/by-name/po/pokemon-colorscripts/package.nix
+++ b/pkgs/by-name/po/pokemon-colorscripts/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   src = fetchFromGitLab {
     owner = "phoneybadger";
     repo = "pokemon-colorscripts";
-    rev = "8fab453f15eeb20cbae61e297698e2a892a690b9";
+    rev = "5802ff67520be2ff6117a0abc78a08501f6252ad";
     hash = "sha256-gKVmpHKt7S2XhSxLDzbIHTjJMoiIk69Fch202FZffqU=";
   };
 
