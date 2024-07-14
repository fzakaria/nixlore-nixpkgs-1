From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] dwarf-fortress: remove unused dependencies
Date: Sun, 14 Jul 2024 01:19:15 +0000
Message-ID: <326972.patch.6cceff78dcdd@nixpkgs.nixlore.dev>
In-Reply-To: <326972@nixpkgs.nixlore.dev>
References: <326972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326972/commits/6cceff78dcdd379a55abca020230c1c49edd88e3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37cd3a3f20ffba3666b3dba31a8efb01b1e24c54)
---
 pkgs/games/dwarf-fortress/game.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
index 0cef2cf866a6..22bf7bb439fa 100644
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
