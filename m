From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] avrdude: format with nixpkgs-fmt
Date: Sat, 02 Dec 2023 01:52:17 +0000
Message-ID: <271568.patch.10fef66ab00d@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/10fef66ab00d3651e6657058316f1b775bb6fd75
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/avrdude/default.nix | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
index 0f6bd8b6befc..b2b3f7c3fcfe 100644
--- a/pkgs/development/embedded/avrdude/default.nix
+++ b/pkgs/development/embedded/avrdude/default.nix
@@ -1,7 +1,20 @@
-{ lib, stdenv, fetchFromGitHub, cmake, bison, flex, libusb-compat-0_1, libelf
-, libftdi1, readline
-# documentation building is broken on darwin
-, docSupport ? (!stdenv.isDarwin), texliveMedium, texinfo, texi2html, unixtools }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, bison
+, flex
+, libusb-compat-0_1
+, libelf
+, libftdi1
+, readline
+  # documentation building is broken on darwin
+, docSupport ? (!stdenv.isDarwin)
+, texliveMedium
+, texinfo
+, texi2html
+, unixtools
+}:
 
 stdenv.mkDerivation rec {
   pname = "avrdude";
