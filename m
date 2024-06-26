From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] spot: add `appstream-glib` to nativeBuildInputs
Date: Wed, 26 Jun 2024 00:50:42 +0000
Message-ID: <322529.patch.1d9b7ecaed4a@nixpkgs.nixlore.dev>
In-Reply-To: <322529@nixpkgs.nixlore.dev>
References: <322529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322529/commits/1d9b7ecaed4af5318711eebcdf4d8c17e65784b4
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is required while building to validate appstream information
---
 pkgs/by-name/sp/spot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spot/package.nix b/pkgs/by-name/sp/spot/package.nix
index 2dcf3c090ef4..8415da2f07a3 100644
--- a/pkgs/by-name/sp/spot/package.nix
+++ b/pkgs/by-name/sp/spot/package.nix
@@ -6,6 +6,7 @@
   cargo,
   rustc,
   alsa-lib,
+  appstream-glib,
   blueprint-compiler,
   desktop-file-utils,
   gettext,
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cargo
     rustc
+    appstream-glib
     blueprint-compiler
     desktop-file-utils
     gettext
