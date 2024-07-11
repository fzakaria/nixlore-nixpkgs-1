From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/39] qodem: format with `nixfmt-rfc-style`
Date: Thu, 11 Jul 2024 23:21:02 +0000
Message-ID: <326402.patch.956487c28ba8@nixpkgs.nixlore.dev>
In-Reply-To: <326402@nixpkgs.nixlore.dev>
References: <326402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326402/commits/956487c28ba8aba31c71aa045728031d6ea2dc02
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qodem/package.nix | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qodem/package.nix b/pkgs/by-name/qo/qodem/package.nix
index 6451a7d8d316..7cf505f91449 100644
--- a/pkgs/by-name/qo/qodem/package.nix
+++ b/pkgs/by-name/qo/qodem/package.nix
@@ -1,4 +1,14 @@
-{ lib, stdenv, fetchFromGitHub, autoconf, automake, ncurses, SDL, gpm, miniupnpc }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  ncurses,
+  SDL,
+  gpm,
+  miniupnpc,
+}:
 
 stdenv.mkDerivation rec {
   pname = "qodem";
@@ -11,8 +21,16 @@ stdenv.mkDerivation rec {
     sha256 = "NAdcTVmNrDa3rbsbxJxFoI7sz5NK5Uw+TbP+a1CdB+Q=";
   };
 
-  nativeBuildInputs = [ autoconf automake ];
-  buildInputs = [ ncurses SDL gpm miniupnpc ];
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+  buildInputs = [
+    ncurses
+    SDL
+    gpm
+    miniupnpc
+  ];
 
   meta = with lib; {
     homepage = "https://qodem.sourceforge.net/";
