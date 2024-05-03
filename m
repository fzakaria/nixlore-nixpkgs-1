From: "Cat" <denperidge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Syncthing: fix syntax (via @johnhamelink )
Date: Fri, 03 May 2024 15:34:55 +0000
Message-ID: <308832.patch.8d5c5bfbcd9f@nixpkgs.nixlore.dev>
In-Reply-To: <308832@nixpkgs.nixlore.dev>
References: <308832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308832/commits/8d5c5bfbcd9ffbc0f631c1656b6bf01a9dc8955e
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit should be rebased/squashed into the previous one if ofborg cleares it!

Co-authored-by: John Hamelink <me@johnhame.link>
---
 nixos/modules/services/networking/syncthing.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index e65d3aceb0ad..94ff838b50e0 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -369,7 +369,7 @@ in {
                   };
 
                   type = mkOption {
-                    type = enum [ "sendreceive" "sendonly" "receiveonly" "receiveencrypted" ];
+                    type = types.enum [ "sendreceive" "sendonly" "receiveonly" "receiveencrypted" ];
                     default = "sendreceive";
                     description = ''
                       Controls how the folder is handled by Syncthing.
