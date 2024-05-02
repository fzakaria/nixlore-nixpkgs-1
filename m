From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/xkb: improve slightly misleading dir option description
Date: Thu, 02 May 2024 09:05:20 +0000
Message-ID: <308475.patch.5e600da2158b@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475/commits/5e600da2158b83b686c78045cf028ac19c5a31c9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/xkb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/xkb.nix b/nixos/modules/config/xkb.nix
index f41269fc4d0e..f864c1f5bfe8 100644
--- a/nixos/modules/config/xkb.nix
+++ b/nixos/modules/config/xkb.nix
@@ -17,7 +17,7 @@ in
       default = "${pkgs.xkeyboard_config}/etc/X11/xkb";
       defaultText = lib.literalExpression ''"''${pkgs.xkeyboard_config}/etc/X11/xkb"'';
       description = ''
-        Path used for -xkbdir xserver parameter.
+        Path to the xkb configs which are symlinked to /etc/X11/xkb and will be used for the `-xkbdir` xserver parameter.
       '';
     };
 
