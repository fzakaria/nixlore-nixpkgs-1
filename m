From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hyprlandPlugins.hypr-dynamic-cursors: 0-unstable-2024-12-19 -> 0-unstable-2025-01-27
Date: Sun, 02 Feb 2025 08:31:34 +0000
Message-ID: <378756.patch.619ccc288832@nixpkgs.nixlore.dev>
In-Reply-To: <378756@nixpkgs.nixlore.dev>
References: <378756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378756/commits/619ccc288832b325d2644fdaa12316ccfe546c27
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
index 9ca164b1887c..d6155639033e 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hypr-dynamic-cursors.nix
@@ -8,13 +8,13 @@
 
 mkHyprlandPlugin hyprland {
   pluginName = "hypr-dynamic-cursors";
-  version = "0-unstable-2024-12-19";
+  version = "0-unstable-2025-01-27";
 
   src = fetchFromGitHub {
     owner = "VirtCode";
     repo = "hypr-dynamic-cursors";
-    rev = "111669a699f998b5eb5a0d5610b5fcb748aab038";
-    hash = "sha256-EeNVNDNxbz1dGWs/jJ/JQbZtWkN+i4qfU7SAiQOMwwY=";
+    rev = "4d1d88522bbeefd07a9113dd5449a0a288d11ba8";
+    hash = "sha256-BTYq6SDfUvhLH/Zjc0sGr19m5qnjB9Vn3OfIpxumsyk=";
   };
 
   dontUseCmakeConfigure = true;
