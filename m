From: "arminius-smh" <armin@sprejz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-displays: update to python3Packages
Date: Sun, 09 Feb 2025 09:17:39 +0000
Message-ID: <380573.patch.f8d2621893b8@nixpkgs.nixlore.dev>
In-Reply-To: <380573@nixpkgs.nixlore.dev>
References: <380573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380573/commits/f8d2621893b8b6fe42ca84579165e021b3269efe
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-displays/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-displays/package.nix b/pkgs/by-name/nw/nwg-displays/package.nix
index a59d24afe44f..a79a98919b75 100644
--- a/pkgs/by-name/nw/nwg-displays/package.nix
+++ b/pkgs/by-name/nw/nwg-displays/package.nix
@@ -7,13 +7,13 @@
   gtk-layer-shell,
   gtk3,
   pango,
-  python310Packages,
+  python3Packages,
   wrapGAppsHook3,
   hyprlandSupport ? true,
   wlr-randr,
 }:
 
-python310Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "nwg-displays";
   version = "0.3.22";
 
@@ -39,9 +39,9 @@ python310Packages.buildPythonApplication rec {
       gdk-pixbuf
       gtk-layer-shell
       pango
-      python310Packages.gst-python
-      python310Packages.i3ipc
-      python310Packages.pygobject3
+      python3Packages.gst-python
+      python3Packages.i3ipc
+      python3Packages.pygobject3
     ]
     ++ lib.optionals hyprlandSupport [
       wlr-randr
