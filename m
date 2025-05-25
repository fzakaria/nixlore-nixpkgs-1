From: "Adam M. Szalkowski" <adam@szalkowski.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] hyprlandPlugins.hy3: 0.48.0 -> 0.49.0
Date: Sun, 25 May 2025 10:01:12 +0000
Message-ID: <410753.patch.49189325fd9b@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/49189325fd9bc0c756ed4276a9049a45ccbee80f
X-GitHub-Login: felixsinger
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
