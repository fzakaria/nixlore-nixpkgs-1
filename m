From: "Paul Grandperrin" <paul.grandperrin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yuzu: small fixes
Date: Sat, 13 Jan 2024 13:40:37 +0000
Message-ID: <280731.patch.481cfacdee88@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731/commits/481cfacdee88f52cd38be506b362a02c9006e3b7
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/yuzu.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/games/yuzu.nix b/nixos/modules/services/games/yuzu.nix
index 1eab33ce181e..8e1d72caf801 100644
--- a/nixos/modules/services/games/yuzu.nix
+++ b/nixos/modules/services/games/yuzu.nix
@@ -1,4 +1,4 @@
-{ config, pkgs, lib, inputs, ... }:
+{ config, pkgs, lib, ... }:
 with lib; let
   cfg = config.services.yuzu;
 in {
@@ -129,7 +129,7 @@ in {
           type = types.bool;
           default = false;
           description = mdDoc ''
-            Allow yuzu Community Moderators to moderate on your room
+            Allow yuzu Community Moderators to moderate on your room.
           '';
         };
       };
