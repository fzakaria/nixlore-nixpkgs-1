From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfce4-settings: 4.20.0 -> 4.20.1
Date: Sun, 09 Feb 2025 11:33:54 +0000
Message-ID: <380607.patch.9f49de26057c@nixpkgs.nixlore.dev>
In-Reply-To: <380607@nixpkgs.nixlore.dev>
References: <380607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380607/commits/9f49de26057c35d916d4745dcba546f4355f3336
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-settings/-/compare/xfce4-settings-4.20.0..xfce4-settings-4.20.1
---
 pkgs/desktops/xfce/core/xfce4-settings/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
index 53b026f8be4d..5e3713dc7393 100644
--- a/pkgs/desktops/xfce/core/xfce4-settings/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
@@ -7,6 +7,8 @@
 , gtk-layer-shell
 , glib
 , libnotify
+, libX11
+, libXext
 , libxfce4ui
 , libxfce4util
 , libxklavier
@@ -24,9 +26,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-settings";
-  version = "4.20.0";
+  version = "4.20.1";
 
-  sha256 = "sha256-0fMuAucyxLr2VzQqAB0CL+HgkHNJctiVNZmUmTNzaPc=";
+  sha256 = "sha256-9BFO1cN0etDHJzkGHl5GKL2qzJTlpaP/qfvfz6KWaMI=";
 
   nativeBuildInputs = [
     wayland-scanner
@@ -39,6 +41,8 @@ mkXfceDerivation {
     gtk3
     gtk-layer-shell
     libnotify
+    libX11
+    libXext
     libxfce4ui
     libxfce4util
     libxklavier
