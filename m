From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/93] gnome.gnome-power-manager: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:50 +0000
Message-ID: <333917.patch.329d59cb9e21@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/329d59cb9e211ea8897f7e5270b1f80716f6820e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apps/gnome-power-manager/default.nix      | 29 ++++++++++---------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix b/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
index 0f630593101b..88e8f2d0dc26 100644
--- a/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-power-manager/default.nix
@@ -1,17 +1,18 @@
-{ stdenv
-, lib
-, gettext
-, fetchurl
-, pkg-config
-, gtk3
-, glib
-, meson
-, ninja
-, upower
-, python3
-, desktop-file-utils
-, wrapGAppsHook3
-, gnome
+{
+  stdenv,
+  lib,
+  gettext,
+  fetchurl,
+  pkg-config,
+  gtk3,
+  glib,
+  meson,
+  ninja,
+  upower,
+  python3,
+  desktop-file-utils,
+  wrapGAppsHook3,
+  gnome,
 }:
 
 stdenv.mkDerivation rec {
