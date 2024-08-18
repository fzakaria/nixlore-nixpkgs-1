From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] karabiner-elements: format with nixfmt-rfc-style
Date: Sun, 18 Aug 2024 22:55:35 +0000
Message-ID: <335700.patch.f88424f5d8ae@nixpkgs.nixlore.dev>
In-Reply-To: <335700@nixpkgs.nixlore.dev>
References: <335700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335700/commits/f88424f5d8ae28bc589a005a83ddcadd596ab5ec
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/karabiner-elements/default.nix     | 20 ++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/karabiner-elements/default.nix b/pkgs/os-specific/darwin/karabiner-elements/default.nix
index 367f7bc0ad44..b2e7d1235bb3 100644
--- a/pkgs/os-specific/darwin/karabiner-elements/default.nix
+++ b/pkgs/os-specific/darwin/karabiner-elements/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchurl, cpio, xar, undmg }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cpio,
+  xar,
+  undmg,
+}:
 
 stdenv.mkDerivation rec {
   pname = "karabiner-elements";
@@ -9,9 +16,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-gmJwoht/Tfm5qMecmq1N6PSAIfWOqsvuHU8VDJY8bLw=";
   };
 
-  outputs = [ "out" "driver" ];
+  outputs = [
+    "out"
+    "driver"
+  ];
 
-  nativeBuildInputs = [ cpio xar undmg ];
+  nativeBuildInputs = [
+    cpio
+    xar
+    undmg
+  ];
 
   unpackPhase = ''
     undmg $src
