From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gnome-firmware: format
Date: Wed, 06 Nov 2024 14:54:58 +0000
Message-ID: <354031.patch.06c1ed782d9c@nixpkgs.nixlore.dev>
In-Reply-To: <354031@nixpkgs.nixlore.dev>
References: <354031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354031/commits/06c1ed782d9c3881ebb9b231fb929d9ce4746431
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/gnome-firmware/default.nix           | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/gnome-firmware/default.nix b/pkgs/applications/misc/gnome-firmware/default.nix
index 16749bc2292d..665d08cae386 100644
--- a/pkgs/applications/misc/gnome-firmware/default.nix
+++ b/pkgs/applications/misc/gnome-firmware/default.nix
@@ -1,21 +1,22 @@
-{ stdenv
-, lib
-, fetchFromGitLab
-, gitUpdater
-, appstream-glib
-, desktop-file-utils
-, fwupd
-, gettext
-, glib
-, gtk4
-, libadwaita
-, libxmlb
-, meson
-, ninja
-, pkg-config
-, systemd
-, help2man
-, wrapGAppsHook4
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  appstream-glib,
+  desktop-file-utils,
+  fwupd,
+  gettext,
+  glib,
+  gtk4,
+  libadwaita,
+  libxmlb,
+  meson,
+  ninja,
+  pkg-config,
+  systemd,
+  help2man,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation rec {
