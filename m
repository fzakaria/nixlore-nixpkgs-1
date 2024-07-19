From: "Meow" <schutten@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update frigate.nix
Date: Fri, 19 Jul 2024 10:13:11 +0000
Message-ID: <328393.patch.a57e043a5523@nixpkgs.nixlore.dev>
In-Reply-To: <328393@nixpkgs.nixlore.dev>
References: <328393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328393/commits/a57e043a5523f0c0fe84edb21d4fca717be41462
X-GitHub-Login: GrumpyMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/frigate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index c3ec4a3c76c3..8fd3d19a0935 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -39,7 +39,7 @@ let
                 '';
               };
               roles = mkOption {
-                type = listOf (enum [ "detect" "record" "rtmp" ]);
+                type = listOf (enum [ "detect" "record" "rtmp" "audio" ]);
                 example = literalExpression ''
                   [ "detect" "rtmp" ]
                 '';
