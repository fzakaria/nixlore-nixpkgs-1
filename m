From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] identity: format with nixfmt
Date: Wed, 26 Jun 2024 01:01:01 +0000
Message-ID: <322531.patch.cc4f9ca3a1e6@nixpkgs.nixlore.dev>
In-Reply-To: <322531@nixpkgs.nixlore.dev>
References: <322531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322531/commits/cc4f9ca3a1e626833b4093808b9d6429af922bcf
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 39 ++++++++++++++--------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index debc7e2f423b..033eb5496cc1 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -1,24 +1,25 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, rustPlatform
-, nix-update-script
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  nix-update-script,
 
-, appstream
-, blueprint-compiler
-, cargo
-, desktop-file-utils
-, meson
-, ninja
-, pkg-config
-, rustc
-, wrapGAppsHook4
+  appstream,
+  blueprint-compiler,
+  cargo,
+  desktop-file-utils,
+  meson,
+  ninja,
+  pkg-config,
+  rustc,
+  wrapGAppsHook4,
 
-, dav1d
-, gst_all_1
-, gtk4
-, libadwaita
-, libwebp
+  dav1d,
+  gst_all_1,
+  gtk4,
+  libadwaita,
+  libwebp,
 }:
 
 stdenv.mkDerivation rec {
