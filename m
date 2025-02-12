From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/66] nixos/display: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:35 +0000
Message-ID: <381524.patch.fc511cb408fc@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/fc511cb408fc5500eb833cbac3cc34014fd6cd55
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/display.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
index 9aeb9d8fab09..29e205c81de9 100644
--- a/nixos/modules/services/hardware/display.nix
+++ b/nixos/modules/services/hardware/display.nix
@@ -63,7 +63,7 @@ in
       type = with lib.types; attrsOf (listOf str);
       default = { };
       description = ''
-        Exposes EDID files from users-sourced database at https://github.com/linuxhw/EDID
+        Exposes EDID files from users-sourced database at <https://github.com/linuxhw/EDID>
 
         Attribute names will be mapped to EDID filenames `<NAME>.bin`.
 
@@ -100,7 +100,7 @@ in
         Attribute set of XFree86 Modelines automatically converted
         and exposed as `edid/<name>.bin` files in initrd.
         See for more information:
-        - https://en.wikipedia.org/wiki/XFree86_Modeline
+        - <https://en.wikipedia.org/wiki/XFree86_Modeline>
       '';
       example = lib.literalExpression ''
         {
