From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hyprlandPlugins.hyprspace: 0-unstable-2024-12-08 -> 0-unstable-2025-01-18
Date: Sun, 02 Feb 2025 08:31:37 +0000
Message-ID: <378756.patch.89c1b0ebde24@nixpkgs.nixlore.dev>
In-Reply-To: <378756@nixpkgs.nixlore.dev>
References: <378756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378756/commits/89c1b0ebde249a6a28edb52d50195da1d3622690
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark as broken.
---
 .../window-managers/hyprwm/hyprland-plugins/hyprspace.nix  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
index ca470d454430..0aeced6c76bb 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hyprspace.nix
@@ -8,13 +8,13 @@
 
 mkHyprlandPlugin hyprland {
   pluginName = "hyprspace";
-  version = "0-unstable-2024-12-08";
+  version = "0-unstable-2025-01-18";
 
   src = fetchFromGitHub {
     owner = "KZDKM";
     repo = "hyprspace";
-    rev = "e2d561c933cd085d68bf0b39c4f78870ad0abbc2";
-    hash = "sha256-YiLUDw14NaavML8y9rxXxO7q+j3b/ghQhBmIy0+/Zmk=";
+    rev = "1b5865f4ac9a04ba614df50de7acfaa40dcb852f";
+    hash = "sha256-YQgW4QifYIcNaFF4nMw0LpllXn0rhk/Yb6cwyH3PB9o=";
   };
 
   dontUseCmakeConfigure = true;
@@ -36,5 +36,6 @@ mkHyprlandPlugin hyprland {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ donovanglover ];
+    broken = true; # Doesn't work on Hyprland v0.47.0+
   };
 }
