From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/93] gnome.gnome-nibbles: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:27 +0000
Message-ID: <333917.patch.798db4f748a5@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/798db4f748a53d38d4f1d13655fc8af1c7423866
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/games/gnome-nibbles/default.nix     | 37 ++++++++++---------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/desktops/gnome/games/gnome-nibbles/default.nix b/pkgs/desktops/gnome/games/gnome-nibbles/default.nix
index 58538d24bd49..ea33e299a6fd 100644
--- a/pkgs/desktops/gnome/games/gnome-nibbles/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-nibbles/default.nix
@@ -1,21 +1,22 @@
-{ lib
-, stdenv
-, fetchurl
-, pkg-config
-, gnome
-, gtk4
-, wrapGAppsHook4
-, librsvg
-, gsound
-, gettext
-, itstool
-, vala
-, libxml2
-, libgee
-, libgnome-games-support_2_0
-, meson
-, ninja
-, desktop-file-utils
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnome,
+  gtk4,
+  wrapGAppsHook4,
+  librsvg,
+  gsound,
+  gettext,
+  itstool,
+  vala,
+  libxml2,
+  libgee,
+  libgnome-games-support_2_0,
+  meson,
+  ninja,
+  desktop-file-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
