From: "blahbaka" <penelope.zhong@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.impatience: add gnome 48 support
Date: Fri, 13 Jun 2025 14:50:06 +0000
Message-ID: <416471.patch.414256e94760@nixpkgs.nixlore.dev>
In-Reply-To: <416471@nixpkgs.nixlore.dev>
References: <416471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416471/commits/414256e94760ca72bd1c841117f76a7f046d2a44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnomeExtensions.impatience: update version to unstable

Co-authored-by: emaryn <197520219+emaryn@users.noreply.github.com>
(cherry picked from commit 9add0a14ed2b3dea3035bf887ef870689541e86a)
---
 pkgs/desktops/gnome/extensions/impatience/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/impatience/default.nix b/pkgs/desktops/gnome/extensions/impatience/default.nix
index e9c1922175a0..650f85a1252c 100644
--- a/pkgs/desktops/gnome/extensions/impatience/default.nix
+++ b/pkgs/desktops/gnome/extensions/impatience/default.nix
@@ -5,15 +5,15 @@
   glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "gnome-shell-extension-impatience";
-  version = "0.5.2";
+  version = "0.5.2-unstable-2025-02-24";
 
   src = fetchFromGitHub {
     owner = "timbertson";
     repo = "gnome-shell-impatience";
-    tag = "version-${version}";
-    hash = "sha256-Z+tpmmGbC1rgV4U1w6qM3g85FwpRvzHbBCmFCfcmc60=";
+    rev = "527295a35b352596fed1fc07799f1e0792a77040"; # shows gnome 48 support
+    hash = "sha256-9xfZcKJpBttSP2IbGtjo4UxFEnADgQjyV3vx0jSg8nI=";
   };
 
   buildInputs = [
