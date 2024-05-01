From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] vscode-extensions: sort arguments
Date: Wed, 01 May 2024 16:10:40 +0000
Message-ID: <308318.patch.6cec7d924c27@nixpkgs.nixlore.dev>
In-Reply-To: <308318@nixpkgs.nixlore.dev>
References: <308318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308318/commits/6cec7d924c27aed6bd1ad87783f72ce7b458d4a9
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 53 ++++++++++---------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 63bb171b6671..7f13528680bf 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1,29 +1,30 @@
-{ config
-, lib
-, fetchurl
-, callPackage
-, vscode-utils
-, asciidoctor
-, nodePackages
-, python3Packages
-, jdk
-, llvmPackages
-, llvmPackages_14
-, nixpkgs-fmt
-, protobuf
-, jq
-, shellcheck
-, moreutils
-, racket
-, clojure-lsp
-, alejandra
-, millet
-, shfmt
-, typst-lsp
-, typst-preview
-, autoPatchelfHook
-, zlib
-, stdenv
+{
+  alejandra,
+  asciidoctor,
+  autoPatchelfHook,
+  callPackage,
+  clojure-lsp,
+  config,
+  fetchurl,
+  jdk,
+  jq,
+  lib,
+  llvmPackages,
+  llvmPackages_14,
+  millet,
+  moreutils,
+  nixpkgs-fmt,
+  nodePackages,
+  protobuf,
+  python3Packages,
+  racket,
+  shellcheck,
+  shfmt,
+  stdenv,
+  typst-lsp,
+  typst-preview,
+  vscode-utils,
+  zlib,
 }:
 
 let
