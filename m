From: "Philip Abernethy" <gitlab.rddlf@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] goverlay: sort arguments alphabetically
Date: Wed, 25 Dec 2024 21:24:38 +0000
Message-ID: <368202.patch.b8f8d83d5c1e@nixpkgs.nixlore.dev>
In-Reply-To: <368202@nixpkgs.nixlore.dev>
References: <368202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368202/commits/b8f8d83d5c1e014f22c775d832347c367571fcf4
X-GitHub-Login: Chais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/goverlay/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/graphics/goverlay/default.nix b/pkgs/tools/graphics/goverlay/default.nix
index b7521527c373..ae0beb65cc65 100644
--- a/pkgs/tools/graphics/goverlay/default.nix
+++ b/pkgs/tools/graphics/goverlay/default.nix
@@ -1,28 +1,28 @@
 {
   lib,
-  writeScriptBin,
-  bash,
   stdenv,
   fetchFromGitHub,
+  bash,
+  breeze-qt5,
+  coreutils,
   fpc,
+  git,
+  gnugrep,
   lazarus-qt5,
-  wrapQtAppsHook,
-  breeze-qt5,
   libGL,
   libGLU,
+  libnotify,
   libqtpas,
   libX11,
-  coreutils,
-  git,
-  gnugrep,
-  libnotify,
+  nix-update-script,
   polkit,
   procps,
   systemd,
   util-linux,
   vulkan-tools,
   which,
-  nix-update-script,
+  wrapQtAppsHook,
+  writeScriptBin,
 }:
 
 let
