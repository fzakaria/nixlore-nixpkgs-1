From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cobang: nixfmt
Date: Mon, 25 Nov 2024 11:30:22 +0000
Message-ID: <358962.patch.86476b482968@nixpkgs.nixlore.dev>
In-Reply-To: <358962@nixpkgs.nixlore.dev>
References: <358962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358962/commits/86476b482968df3e91933dc61d21fbb923a827f3
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobang/package.nix | 50 ++++++++++++++++--------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index 4d2cf6e40c34..16c06bfbf31c 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -1,24 +1,25 @@
-{ lib
-, buildPythonApplication
-, fetchFromGitHub
-, brotlicffi
-, gst-python
-, kiss-headers
-, logbook
-, pillow
-, pygobject3
-, python-zbar
-, requests
-, single-version
-, gobject-introspection
-, gtk3
-, libhandy
-, librsvg
-, networkmanager
-, setuptools
-, python
-, pytestCheckHook
-, wrapGAppsHook3
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  brotlicffi,
+  gst-python,
+  kiss-headers,
+  logbook,
+  pillow,
+  pygobject3,
+  python-zbar,
+  requests,
+  single-version,
+  gobject-introspection,
+  gtk3,
+  libhandy,
+  librsvg,
+  networkmanager,
+  setuptools,
+  python,
+  pytestCheckHook,
+  wrapGAppsHook3,
 }:
 
 buildPythonApplication rec {
@@ -48,7 +49,7 @@ buildPythonApplication rec {
 
   buildInputs = [
     # Requires v4l2src
-   (gst_all_1.gst-plugins-good.override { gtkSupport = true; });
+    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
     # For gobject namespaces
     libhandy
     networkmanager
@@ -96,7 +97,10 @@ buildPythonApplication rec {
     description = "QR code scanner desktop app for Linux";
     homepage = "https://github.com/hongquan/CoBang";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ aleksana dvaerum ];
+    maintainers = with maintainers; [
+      aleksana
+      dvaerum
+    ];
     mainProgram = "cobang";
     platforms = lib.platforms.linux;
   };
