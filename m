From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qemu: drop unused inputs
Date: Fri, 24 Jan 2025 14:15:06 +0000
Message-ID: <376394.patch.44bbc61a1271@nixpkgs.nixlore.dev>
In-Reply-To: <376394@nixpkgs.nixlore.dev>
References: <376394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376394/commits/44bbc61a12717710fb8478ab1285733bbd6350c9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 5853f258c4f0..63675696b3b3 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -1,5 +1,5 @@
-{ lib, stdenv, fetchurl, fetchpatch, python3Packages, zlib, pkg-config, glib, overrideSDK, buildPackages
-, pixman, vde2, alsa-lib, flex, pcre2
+{ lib, stdenv, fetchurl, fetchpatch, python3Packages, zlib, pkg-config, glib, buildPackages
+, pixman, vde2, alsa-lib, flex
 , bison, lzo, snappy, libaio, libtasn1, gnutls, curl, dtc, ninja, meson, perl
 , sigtool
 , makeWrapper, removeReferencesTo
