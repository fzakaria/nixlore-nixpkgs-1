From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] nixos/.../sxwm.nix: re-added "with lib" since things seemed to break after that change
Date: Mon, 19 May 2025 12:09:54 +0000
Message-ID: <408696.patch.89b647709117@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/89b6477091176813f54cba36a03122e1df7ffc14
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/sxwm.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/window-managers/sxwm.nix b/nixos/modules/services/x11/window-managers/sxwm.nix
index 84d76207fe6c..9492c9c11ddc 100644
--- a/nixos/modules/services/x11/window-managers/sxwm.nix
+++ b/nixos/modules/services/x11/window-managers/sxwm.nix
@@ -5,6 +5,7 @@
   ...
 }:
 
+with lib;
 
 let
 
