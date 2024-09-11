From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] waycheck: nixfmt
Date: Wed, 11 Sep 2024 03:43:50 +0000
Message-ID: <341142.patch.57f3f9e9232c@nixpkgs.nixlore.dev>
In-Reply-To: <341142@nixpkgs.nixlore.dev>
References: <341142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341142/commits/57f3f9e9232c9e804bb2a3260a08c9e1f8fa64bf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c622eb91dddd02ebeffdccee4d95c2dfd9c8cf3)
---
 pkgs/by-name/wa/waycheck/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/wa/waycheck/package.nix b/pkgs/by-name/wa/waycheck/package.nix
index 585346a7f310..7f5e112b4a62 100644
--- a/pkgs/by-name/wa/waycheck/package.nix
+++ b/pkgs/by-name/wa/waycheck/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, qt6
-, wayland
-, glib
-, wrapGAppsHook3
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  qt6,
+  wayland,
+  glib,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
