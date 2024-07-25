From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.xfce4-screenshooter: 1.10.6 -> 1.11.0
Date: Thu, 25 Jul 2024 13:26:04 +0000
Message-ID: <329902.patch.e3e3eb56de95@nixpkgs.nixlore.dev>
In-Reply-To: <329902@nixpkgs.nixlore.dev>
References: <329902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329902/commits/e3e3eb56de95e3c7f353117635568b0db555b02d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-screenshooter/-/compare/xfce4-screenshooter-1.10.6...xfce4-screenshooter-1.11.0
---
 .../xfce/applications/xfce4-screenshooter/default.nix       | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix b/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix
index 14c2244a760a..d26723aefdfd 100644
--- a/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-screenshooter/default.nix
@@ -8,7 +8,6 @@
 , libXfixes
 , libXtst
 , libxml2
-, libsoup_3
 , libxfce4ui
 , libxfce4util
 , wayland
@@ -24,10 +23,10 @@
 mkXfceDerivation {
   category = "apps";
   pname = "xfce4-screenshooter";
-  version = "1.10.6";
+  version = "1.11.0";
   odd-unstable = false;
 
-  sha256 = "sha256-g3wYIyJEnYCFhCs6YXzfEe5lnvIY8ACN/m7He+ww3mA=";
+  sha256 = "sha256-DMLGaDHmwDDHvOMev/QKvmDr6AQ6Qnzxf3YCbf0/nXg=";
 
   nativeBuildInputs = [
     wayland-scanner
@@ -41,7 +40,6 @@ mkXfceDerivation {
     libXfixes
     libXtst
     libxml2
-    libsoup_3
     libxfce4ui
     libxfce4util
     wayland
