From: "rjpc" <ryan@rjpc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iortcw: add rjpcasalino as maintainer
Date: Fri, 12 Jan 2024 13:22:47 +0000
Message-ID: <280498.patch.8b5217b6deab@nixpkgs.nixlore.dev>
In-Reply-To: <280498@nixpkgs.nixlore.dev>
References: <280498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280498/commits/8b5217b6deabc37b0114552cfce8c445e7567cc5
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/iortcw/sp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/iortcw/sp.nix b/pkgs/games/iortcw/sp.nix
index 66944c49ddd4..a61cb05c3319 100644
--- a/pkgs/games/iortcw/sp.nix
+++ b/pkgs/games/iortcw/sp.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
     homepage = src.meta.homepage;
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rjpcasalino ];
   };
 }
