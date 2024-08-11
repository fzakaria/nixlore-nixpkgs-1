From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/93] gnome.gnome-initial-setup: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:49 +0000
Message-ID: <333917.patch.5f5c3a54d459@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/5f5c3a54d4595c2400b5b97a686470555f4dc7e8
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core/gnome-initial-setup/default.nix      | 69 ++++++++++---------
 1 file changed, 35 insertions(+), 34 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix b/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
index 2d40503c1d70..6286830a0b88 100644
--- a/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
@@ -1,37 +1,38 @@
-{ stdenv
-, lib
-, fetchurl
-, substituteAll
-, dconf
-, gettext
-, meson
-, ninja
-, pkg-config
-, wrapGAppsHook4
-, gnome
-, accountsservice
-, fontconfig
-, gdm
-, geoclue2
-, geocode-glib_2
-, glib
-, gnome-desktop
-, gtk4
-, libgweather
-, json-glib
-, krb5
-, libpwquality
-, libsecret
-, networkmanager
-, pango
-, polkit
-, webkitgtk_6_0
-, systemd
-, libadwaita
-, libnma-gtk4
-, tzdata
-, gnome-tecla
-, gsettings-desktop-schemas
+{
+  stdenv,
+  lib,
+  fetchurl,
+  substituteAll,
+  dconf,
+  gettext,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  gnome,
+  accountsservice,
+  fontconfig,
+  gdm,
+  geoclue2,
+  geocode-glib_2,
+  glib,
+  gnome-desktop,
+  gtk4,
+  libgweather,
+  json-glib,
+  krb5,
+  libpwquality,
+  libsecret,
+  networkmanager,
+  pango,
+  polkit,
+  webkitgtk_6_0,
+  systemd,
+  libadwaita,
+  libnma-gtk4,
+  tzdata,
+  gnome-tecla,
+  gsettings-desktop-schemas,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
