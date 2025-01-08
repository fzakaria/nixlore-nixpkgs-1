From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] phosh-mobile-settings: format with nixfmt
Date: Wed, 08 Jan 2025 02:31:35 +0000
Message-ID: <372008.patch.77e841ba756b@nixpkgs.nixlore.dev>
In-Reply-To: <372008@nixpkgs.nixlore.dev>
References: <372008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372008/commits/77e841ba756b9d24977e2285725252c38e2e9f9e
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 45 ++++++++++---------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index 7a037e6fc056..34d6e91cabd7 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -1,25 +1,26 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, nixosTests
-, directoryListingUpdater
-, meson
-, ninja
-, pkg-config
-, wayland-scanner
-, wrapGAppsHook4
-, desktop-file-utils
-, feedbackd
-, gnome-desktop
-, gtk4
-, libadwaita
-, lm_sensors
-, phoc
-, phosh
-, wayland-protocols
-, json-glib
-, gsound
-, gmobile
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  nixosTests,
+  directoryListingUpdater,
+  meson,
+  ninja,
+  pkg-config,
+  wayland-scanner,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  feedbackd,
+  gnome-desktop,
+  gtk4,
+  libadwaita,
+  lm_sensors,
+  phoc,
+  phosh,
+  wayland-protocols,
+  json-glib,
+  gsound,
+  gmobile,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
