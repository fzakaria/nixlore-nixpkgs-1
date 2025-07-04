From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/movim: add missing option documentation
Date: Fri, 04 Jul 2025 03:54:54 +0000
Message-ID: <422272.patch.4edc3d77b819@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272/commits/4edc3d77b8197aa6c5f84e33330716c7361661e4
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 766798dd0602..e1d3367276a9 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -295,11 +295,12 @@ in
                     };
                   };
                 };
+                description = "Script minification options";
               };
               style = mkOption {
                 type = types.submodule {
                   options = {
-                    enable = mkEnableOption "Script minification via Lightning CSS";
+                    enable = mkEnableOption "Style minification via Lightning CSS";
                     target = mkOption {
                       type = types.nullOr types.nonEmptyStr;
                       default = null;
@@ -311,6 +312,7 @@ in
                     };
                   };
                 };
+                description = "Style minification options";
               };
               svg = mkOption {
                 type = types.submodule {
@@ -318,6 +320,7 @@ in
                     enable = mkEnableOption "SVG minification via Scour";
                   };
                 };
+                description = "SVG minification options";
               };
             };
           }
