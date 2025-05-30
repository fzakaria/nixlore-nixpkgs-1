From: "viitorags" <vitorgabriels1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pokemon-colorscripts: Fix nixpkgs-vet issues (e.g., maintainers)
Date: Fri, 30 May 2025 20:52:00 +0000
Message-ID: <412473.patch.c0eb92332970@nixpkgs.nixlore.dev>
In-Reply-To: <412473@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473/commits/c0eb923329708656b97a9b3f3e3511794bc851e8
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemon-colorscripts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
index 5f9dd8c4007d..1b6901ad340f 100644
--- a/pkgs/by-name/po/pokemon-colorscripts/package.nix
+++ b/pkgs/by-name/po/pokemon-colorscripts/package.nix
@@ -34,6 +34,6 @@ stdenv.mkDerivation {
     description = "Scripts for Pokémon color manipulation";
     homepage = "https://gitlab.com/phoneybadger/pokemon-colorscripts";
     license = licenses.mit;
-    maintainers = with maintainers; [ viitorags ];
+    maintainers = [ lib.maintainers.viitorags ];
   };
 }
