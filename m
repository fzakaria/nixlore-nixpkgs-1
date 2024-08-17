From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: hardware.gpgSmartcards: add keyword scdaemon to docu
Date: Sat, 17 Aug 2024 10:26:48 +0000
Message-ID: <335337.patch.fe248e6c2f65@nixpkgs.nixlore.dev>
In-Reply-To: <335337@nixpkgs.nixlore.dev>
References: <335337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335337/commits/fe248e6c2f65ec92529f7fd5ab84da306da867ae
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make option easier to find in the context of scdaemon (as the module, for now, only improves usage of scdaemon)
---
 nixos/modules/hardware/gpgsmartcards.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/gpgsmartcards.nix b/nixos/modules/hardware/gpgsmartcards.nix
index cc3f4c769976..3368bf2f6e9d 100644
--- a/nixos/modules/hardware/gpgsmartcards.nix
+++ b/nixos/modules/hardware/gpgsmartcards.nix
@@ -28,7 +28,7 @@ let
   cfg = config.hardware.gpgSmartcards;
 in {
   options.hardware.gpgSmartcards = {
-    enable = mkEnableOption "udev rules for gnupg smart cards";
+    enable = mkEnableOption "udev rules for gnupg smart cards (to use them with user service scdaemon)";
   };
 
   config = mkIf cfg.enable {
