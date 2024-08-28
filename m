From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] textpieces: format with nixfmt-rfc-style
Date: Wed, 28 Aug 2024 04:32:52 +0000
Message-ID: <337865.patch.9dcc21021a3e@nixpkgs.nixlore.dev>
In-Reply-To: <337865@nixpkgs.nixlore.dev>
References: <337865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337865/commits/9dcc21021a3e0cabf2de939da75991aaa706e6e5
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textpieces/package.nix | 33 +++++++++++++-------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/te/textpieces/package.nix b/pkgs/by-name/te/textpieces/package.nix
index c049c07da516..c8f3d7601908 100644
--- a/pkgs/by-name/te/textpieces/package.nix
+++ b/pkgs/by-name/te/textpieces/package.nix
@@ -1,19 +1,20 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, cargo
-, rustc
-, rustPlatform
-, blueprint-compiler
-, glib
-, gtk4
-, libadwaita
-, gtksourceview5
-, wrapGAppsHook4
-, desktop-file-utils
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  cargo,
+  rustc,
+  rustPlatform,
+  blueprint-compiler,
+  glib,
+  gtk4,
+  libadwaita,
+  gtksourceview5,
+  wrapGAppsHook4,
+  desktop-file-utils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
