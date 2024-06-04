From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] dwarf-fortress: remove unused dependencies
Date: Tue, 04 Jun 2024 06:25:36 +0000
Message-ID: <317116.patch.37cd3a3f20ff@nixpkgs.nixlore.dev>
In-Reply-To: <317116@nixpkgs.nixlore.dev>
References: <317116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317116/commits/37cd3a3f20ffba3666b3dba31a8efb01b1e24c54
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/game.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
index 42b68356020f..95a4ff06e570 100644
--- a/pkgs/games/dwarf-fortress/game.nix
+++ b/pkgs/games/dwarf-fortress/game.nix
@@ -2,8 +2,6 @@
 , lib
 , fetchurl
 , SDL
-, SDL_image
-, SDL_ttf
 , SDL2
 , SDL2_image
 , SDL2_mixer
