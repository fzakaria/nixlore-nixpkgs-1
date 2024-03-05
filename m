From: "Nymana" <andre.nyman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/maunium-stickerpicker: Fix module description
Date: Tue, 05 Mar 2024 15:06:37 +0000
Message-ID: <293520.patch.5812a4e12731@nixpkgs.nixlore.dev>
In-Reply-To: <293520@nixpkgs.nixlore.dev>
References: <293520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293520/commits/5812a4e127318030d0225a1706346f978f6f61f8
X-GitHub-Login: hex3562
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/maunium-stickerpicker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/matrix/maunium-stickerpicker.nix b/nixos/modules/services/matrix/maunium-stickerpicker.nix
index b36009a0490a..9abfab0e3015 100644
--- a/nixos/modules/services/matrix/maunium-stickerpicker.nix
+++ b/nixos/modules/services/matrix/maunium-stickerpicker.nix
@@ -24,7 +24,7 @@ let
 in
 {
   options.services.maunium-stickerpicker = with lib; {
-    enable = mkEnableOption (mdDoc "Mautrix-Stickerpicker, a Matrix stickerpicker widget");
+    enable = mkEnableOption (mdDoc "Maunium sticker picker, a Matrix stickerpicker widget");
 
     homeserver_url = mkOption {
       type = types.str;
