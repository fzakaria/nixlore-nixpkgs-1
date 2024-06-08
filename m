From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cartridges: format with nixfmt
Date: Sat, 08 Jun 2024 21:28:40 +0000
Message-ID: <318369.patch.a57781b65a3e@nixpkgs.nixlore.dev>
In-Reply-To: <318369@nixpkgs.nixlore.dev>
References: <318369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318369/commits/a57781b65a3ef9f82d512d82bc8605cebb7125d1
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartridges/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 3674d61fafca..e1ad5fc1de7a 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -1,15 +1,16 @@
-{ blueprint-compiler
-, desktop-file-utils
-, fetchFromGitHub
-, gobject-introspection
-, lib
-, libadwaita
-, meson
-, ninja
-, python3Packages
-, stdenv
-, wrapGAppsHook4
-, nix-update-script
+{
+  blueprint-compiler,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gobject-introspection,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  python3Packages,
+  stdenv,
+  wrapGAppsHook4,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cartridges";
