From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libsForQt5.pix: nixfmt
Date: Wed, 06 Nov 2024 12:41:09 +0000
Message-ID: <354005.patch.2d79445d164f@nixpkgs.nixlore.dev>
In-Reply-To: <354005@nixpkgs.nixlore.dev>
References: <354005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354005/commits/2d79445d164f68a558f8e349861dc1ef2f3f03aa
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/maui/pix.nix | 37 +++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/maui/pix.nix b/pkgs/applications/maui/pix.nix
index b19c5dff7148..c84f6f56d709 100644
--- a/pkgs/applications/maui/pix.nix
+++ b/pkgs/applications/maui/pix.nix
@@ -1,21 +1,22 @@
-{ lib
-, mkDerivation
-, cmake
-, extra-cmake-modules
-, applet-window-buttons
-, karchive
-, kcoreaddons
-, ki18n
-, kio
-, kirigami2
-, mauikit
-, mauikit-filebrowsing
-, mauikit-imagetools
-, qtmultimedia
-, qtquickcontrols2
-, qtlocation
-, exiv2
-, kquickimageedit
+{
+  lib,
+  mkDerivation,
+  cmake,
+  extra-cmake-modules,
+  applet-window-buttons,
+  karchive,
+  kcoreaddons,
+  ki18n,
+  kio,
+  kirigami2,
+  mauikit,
+  mauikit-filebrowsing,
+  mauikit-imagetools,
+  qtmultimedia,
+  qtquickcontrols2,
+  qtlocation,
+  exiv2,
+  kquickimageedit,
 }:
 
 mkDerivation {
