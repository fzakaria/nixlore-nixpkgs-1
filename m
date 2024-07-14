From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] dwarf-fortress: remove unused dependencies
Date: Sun, 14 Jul 2024 20:47:08 +0000
Message-ID: <327204.patch.913c9240cf33@nixpkgs.nixlore.dev>
In-Reply-To: <327204@nixpkgs.nixlore.dev>
References: <327204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327204/commits/913c9240cf3350d443121df03b4181e4f90458c8
X-GitHub-Login: d-xo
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
