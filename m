From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gretl: format with nixfmt
Date: Mon, 02 Dec 2024 22:18:45 +0000
Message-ID: <361237.patch.6bcfe279eb7f@nixpkgs.nixlore.dev>
In-Reply-To: <361237@nixpkgs.nixlore.dev>
References: <361237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361237/commits/6bcfe279eb7fde1b3b9b58bb02ccfd0f7a4955f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/gretl/default.nix            | 33 ++++++++++---------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/science/math/gretl/default.nix b/pkgs/applications/science/math/gretl/default.nix
index 53716e650be4..e92709d2820c 100644
--- a/pkgs/applications/science/math/gretl/default.nix
+++ b/pkgs/applications/science/math/gretl/default.nix
@@ -1,19 +1,20 @@
-{ lib
-, stdenv
-, fetchurl
-, curl
-, fftw
-, gmp
-, gnuplot
-, gtk3
-, gtksourceview3
-, json-glib
-, lapack
-, libxml2
-, mpfr
-, openblas
-, readline
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchurl,
+  curl,
+  fftw,
+  gmp,
+  gnuplot,
+  gtk3,
+  gtksourceview3,
+  json-glib,
+  lapack,
+  libxml2,
+  mpfr,
+  openblas,
+  readline,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
