From: "Adam M. Szalkowski" <adam@szalkowski.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlandPlugins.hy3: 0.48.0 -> 0.49.0
Date: Thu, 22 May 2025 14:45:38 +0000
Message-ID: <409793.patch.9cb88049a203@nixpkgs.nixlore.dev>
In-Reply-To: <409793@nixpkgs.nixlore.dev>
References: <409793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409793/commits/9cb88049a203c9dd655ba3d1f5bbbd1cd151da63
X-GitHub-Login: 0xcharly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41b894265a0bdf746a8d41f7382a07ea5a8cf02e)
---
 .../window-managers/hyprwm/hyprland-plugins/hy3.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix
index 21529b55fb15..5524e1c1d2dc 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix
@@ -8,13 +8,13 @@
 }:
 mkHyprlandPlugin hyprland rec {
   pluginName = "hy3";
-  version = "hl0.48.0";
+  version = "hl0.49.0";
 
   src = fetchFromGitHub {
     owner = "outfoxxed";
     repo = "hy3";
     tag = version;
-    hash = "sha256-CUlxc2u1Y8gpeAl7NKrZxxpeZjyU2DBxOYb8b0haM2M=";
+    hash = "sha256-dYxkdbg6yj8HhuBkCmklMQVR17N7P32R8ir7b7oNxm4=";
   };
 
   nativeBuildInputs = [ cmake ];
