From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutter: revert "treewide: mesa -> libgbm (where appropriate)"
Date: Wed, 18 Dec 2024 01:10:45 +0000
Message-ID: <366034.patch.af3579de5af1@nixpkgs.nixlore.dev>
In-Reply-To: <366034@nixpkgs.nixlore.dev>
References: <366034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366034/commits/af3579de5af18a33ec21b23bbdc21a32b9f7e4b9
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From commit d209d800b7df2d4b05ea1266b14a47cba5da129b
---
 pkgs/by-name/mu/mutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 7bf5de7dc5e0..55bd8a1cae53 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -49,7 +49,7 @@
   libwacom,
   libSM,
   xwayland,
-  libgbm,
+  mesa,
   meson,
   gnome-settings-daemon,
   xorgserver,
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
     gettext
     libxcvt
-    libgbm
+    mesa
     meson
     ninja
     xvfb-run
