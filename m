From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] find-billy: add maintainer annaaurora
Date: Sun, 21 Apr 2024 16:52:26 +0000
Message-ID: <305792.patch.9d53f548c6f7@nixpkgs.nixlore.dev>
In-Reply-To: <305792@nixpkgs.nixlore.dev>
References: <305792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305792/commits/9d53f548c6f7c92012ecd4a02825debe18882596
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/find-billy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/find-billy/default.nix b/pkgs/games/find-billy/default.nix
index 37f38a58041e..89d89dd104f3 100644
--- a/pkgs/games/find-billy/default.nix
+++ b/pkgs/games/find-billy/default.nix
@@ -65,5 +65,6 @@ stdenv.mkDerivation rec {
     homepage = "https://codeberg.org/annaaurora/Find-Billy";
     license = licenses.gpl3Plus;
     platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.annaaurora ];
   };
 }
