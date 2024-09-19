From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xcur2png: format with nixfmt-rfc-style
Date: Thu, 19 Sep 2024 17:14:55 +0000
Message-ID: <343074.patch.4cf65dda7bab@nixpkgs.nixlore.dev>
In-Reply-To: <343074@nixpkgs.nixlore.dev>
References: <343074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343074/commits/4cf65dda7baba339ee9412e3e116232158ae681c
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/xcur2png/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/xcur2png/default.nix b/pkgs/tools/graphics/xcur2png/default.nix
index b120b501db39..0e9e26e3f0c7 100644
--- a/pkgs/tools/graphics/xcur2png/default.nix
+++ b/pkgs/tools/graphics/xcur2png/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, libpng, xorg }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libpng,
+  xorg,
+}:
 
 stdenv.mkDerivation rec {
   pname = "xcur2png";
