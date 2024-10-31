From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unl0kr: fix runaway example
Date: Thu, 31 Oct 2024 01:55:04 +0000
Message-ID: <352516.patch.61ee09bc5f57@nixpkgs.nixlore.dev>
In-Reply-To: <352516@nixpkgs.nixlore.dev>
References: <352516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352516/commits/61ee09bc5f578b43a359a5554affbc2ecd886fe2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We intend with 2 spaces
---
 nixos/modules/system/boot/unl0kr.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
index 3b64f580aaf4..30cf3ff8105e 100644
--- a/nixos/modules/system/boot/unl0kr.nix
+++ b/nixos/modules/system/boot/unl0kr.nix
@@ -30,11 +30,11 @@ in
 
       example = lib.literalExpression ''
         {
-            general.animations = true;
-            theme = {
-                  default = "pmos-dark";
-                  alternate = "pmos-light";
-            };
+          general.animations = true;
+          theme = {
+            default = "pmos-dark";
+            alternate = "pmos-light";
+          };
         }
       '';
       default = { };
