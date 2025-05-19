From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] nixos/.../sxwm.nix: removed "with lib" - hurts performance
Date: Mon, 19 May 2025 12:09:51 +0000
Message-ID: <408696.patch.53226e97f9d8@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/53226e97f9d8b406dabe8231d2a86db98054d3ee
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/sxwm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/sxwm.nix b/nixos/modules/services/x11/window-managers/sxwm.nix
index 9492c9c11ddc..84d76207fe6c 100644
--- a/nixos/modules/services/x11/window-managers/sxwm.nix
+++ b/nixos/modules/services/x11/window-managers/sxwm.nix
@@ -5,7 +5,6 @@
   ...
 }:
 
-with lib;
 
 let
 
