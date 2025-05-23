From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprgrass: 0.8.2-unstable-2025-10-08 -> hl-0.52.2
Date: Fri, 23 May 2025 20:31:48 +0000
Message-ID: <410304.patch.ac40432d9ef5@nixpkgs.nixlore.dev>
In-Reply-To: <410304@nixpkgs.nixlore.dev>
References: <410304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410304/commits/ac40432d9ef56ca9bd7d95f43cc688557b69b7c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hyprland-plugins/hyprgrass.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
index 7d0fbc2f1e16..387126b96534 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprgrass.nix
@@ -12,7 +12,7 @@
 
 mkHyprlandPlugin {
   pluginName = "hyprgrass";
-  version = "0.8.2-unstable-2025-10-08";
+  version = "hl-0.52.2";
 
   src = fetchFromGitHub {
     owner = "horriblename";
