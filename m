From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] spot: format with nixfmt
Date: Wed, 26 Jun 2024 00:50:39 +0000
Message-ID: <322529.patch.dcd96f460247@nixpkgs.nixlore.dev>
In-Reply-To: <322529@nixpkgs.nixlore.dev>
References: <322529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322529/commits/dcd96f460247de8ef79797b11c0f009a27638f70
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spot/package.nix | 45 ++++++++++++++++----------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/sp/spot/package.nix b/pkgs/by-name/sp/spot/package.nix
index 183aae58d167..ddf9a1673caf 100644
--- a/pkgs/by-name/sp/spot/package.nix
+++ b/pkgs/by-name/sp/spot/package.nix
@@ -1,25 +1,26 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nix-update-script
-, meson
-, ninja
-, gettext
-, desktop-file-utils
-, cargo
-, rustPlatform
-, rustc
-, pkg-config
-, glib
-, libadwaita
-, libhandy
-, gtk4
-, openssl
-, alsa-lib
-, libpulseaudio
-, wrapGAppsHook4
-, blueprint-compiler
-, gst_all_1
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  meson,
+  ninja,
+  gettext,
+  desktop-file-utils,
+  cargo,
+  rustPlatform,
+  rustc,
+  pkg-config,
+  glib,
+  libadwaita,
+  libhandy,
+  gtk4,
+  openssl,
+  alsa-lib,
+  libpulseaudio,
+  wrapGAppsHook4,
+  blueprint-compiler,
+  gst_all_1,
 }:
 
 stdenv.mkDerivation rec {
