From: "Baraa Homsi" <baraa.homsi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hyprscroller: 0-unstable-2025-01-30 -> 0-unstable-2025-03-07
Date: Fri, 14 Mar 2025 11:41:46 +0000
Message-ID: <389781.patch.c3a1d9e572a6@nixpkgs.nixlore.dev>
In-Reply-To: <389781@nixpkgs.nixlore.dev>
References: <389781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389781/commits/c3a1d9e572a64173101835e8867b76cbcfc73612
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hyprscroller.nix                | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprscroller.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprscroller.nix
index f782d9df7882..b32093a6dc7b 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprscroller.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprscroller.nix
@@ -9,13 +9,13 @@
 
 mkHyprlandPlugin hyprland {
   pluginName = "hyprscroller";
-  version = "0-unstable-2025-01-30";
+  version = "0-unstable-2025-03-07";
 
   src = fetchFromGitHub {
     owner = "dawsers";
     repo = "hyprscroller";
-    rev = "e4b13544ef3cc235eb9ce51e0856ba47eb36e8ac";
-    hash = "sha256-OYCcIsE25HqVBp8z76Tk1v+SuYR7W1nemk9mDS9GHM8=";
+    rev = "fb3b2ec63c85f22a107bd635890fcb1afc30b01f";
+    hash = "sha256-FErWOeUmyFWPNjE+EYWVvVwXGO7+4lVqZBwiapXa6Yw=";
   };
 
   nativeBuildInputs = [ cmake ];
