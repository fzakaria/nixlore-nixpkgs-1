From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] setzer: format with nixfmt-rfc-style
Date: Tue, 27 Aug 2024 04:10:48 +0000
Message-ID: <337623.patch.a828ae56c7e8@nixpkgs.nixlore.dev>
In-Reply-To: <337623@nixpkgs.nixlore.dev>
References: <337623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337623/commits/a828ae56c7e854421ca601504e0b0e98eaaa37fc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/setzer/default.nix | 37 ++++++++++----------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/editors/setzer/default.nix b/pkgs/applications/editors/setzer/default.nix
index 11e44e4e0001..ee05b4cd00d1 100644
--- a/pkgs/applications/editors/setzer/default.nix
+++ b/pkgs/applications/editors/setzer/default.nix
@@ -1,21 +1,22 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
-, meson
-, ninja
-, gettext
-, appstream
-, appstream-glib
-, wrapGAppsHook4
-, desktop-file-utils
-, gobject-introspection
-, gtk4
-, gtksourceview5
-, libadwaita
-, libportal
-, librsvg
-, poppler_gi
-, webkitgtk_6_0
+{
+  appstream,
+  appstream-glib,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gettext,
+  gobject-introspection,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  libportal,
+  librsvg,
+  meson,
+  ninja,
+  poppler_gi,
+  python3Packages,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
 }:
 
 python3Packages.buildPythonApplication rec {
