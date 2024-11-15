From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] annotator: format using nixfmt
Date: Fri, 15 Nov 2024 22:25:20 +0000
Message-ID: <356293.patch.e29c713fc5e2@nixpkgs.nixlore.dev>
In-Reply-To: <356293@nixpkgs.nixlore.dev>
References: <356293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356293/commits/e29c713fc5e214df030a553a49a74d7435190992
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/annotator/package.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/an/annotator/package.nix b/pkgs/by-name/an/annotator/package.nix
index 115d6db2d8cb..2846180b1564 100644
--- a/pkgs/by-name/an/annotator/package.nix
+++ b/pkgs/by-name/an/annotator/package.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, meson
-, ninja
-, vala
-, wrapGAppsHook3
-, desktop-file-utils
-, libgee
-, pantheon
-, libxml2
-, libhandy
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  vala,
+  wrapGAppsHook3,
+  desktop-file-utils,
+  libgee,
+  pantheon,
+  libxml2,
+  libhandy,
 }:
 
 stdenv.mkDerivation rec {
