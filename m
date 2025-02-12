From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/66] nixos/input-remapper: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:43 +0000
Message-ID: <381524.patch.b51b60b96b12@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/b51b60b96b1265ae9b67593f25faf0285acf9876
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/input-remapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/input-remapper.nix b/nixos/modules/services/misc/input-remapper.nix
index 9ab41547705a..4908abd0bd40 100644
--- a/nixos/modules/services/misc/input-remapper.nix
+++ b/nixos/modules/services/misc/input-remapper.nix
@@ -12,7 +12,7 @@ in
     services.input-remapper = {
       enable = lib.mkEnableOption "input-remapper, an easy to use tool to change the mapping of your input device buttons";
       package = lib.mkPackageOption pkgs "input-remapper" { };
-      enableUdevRules = lib.mkEnableOption "udev rules added by input-remapper to handle hotplugged devices. Currently disabled by default due to https://github.com/sezanzeb/input-remapper/issues/140";
+      enableUdevRules = lib.mkEnableOption "udev rules added by input-remapper to handle hotplugged devices. Currently disabled by default due to <https://github.com/sezanzeb/input-remapper/issues/140>";
       serviceWantedBy = lib.mkOption {
         default = [ "graphical.target" ];
         example = [ "multi-user.target" ];
