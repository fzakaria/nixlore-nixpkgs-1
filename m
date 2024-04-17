From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] dwarf-fortress: dfhack: update to 50.12-r3
Date: Wed, 17 Apr 2024 09:31:06 +0000
Message-ID: <304756.patch.e683c1658d06@nixpkgs.nixlore.dev>
In-Reply-To: <304756@nixpkgs.nixlore.dev>
References: <304756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304756/commits/e683c1658d06c145b342fb6e503f3d60f61069b4
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 87e12211d9c7..156dac32c472 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -85,10 +85,9 @@ let
       needsPatches = true;
     };
     "50.12" = {
-      dfHackRelease = "50.12-r3rc1";
-      hash = "sha256-EcM/FLulGVJgaERFMpYi9O5i1QKZyFb0X4HQagVnO8k=";
-      xmlRev = "425bb89041565432bb5e9574baadbc15a7c5db0e";
-      prerelease = true;
+      dfHackRelease = "50.12-r3";
+      hash = "sha256-2mO8DpNmZRCV7IRY0arf3SMvlO4Pxs61Kxfh3q3k3HU=";
+      xmlRev = "980b1af13acc31660dce632f913c968f52e2b275";
     };
   };
 
