From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] spot: add `appstream-glib` to nativeBuildInputs
Date: Mon, 15 Jul 2024 13:39:08 +0000
Message-ID: <327372.patch.e0a945f2b6b7@nixpkgs.nixlore.dev>
In-Reply-To: <327372@nixpkgs.nixlore.dev>
References: <327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327372/commits/e0a945f2b6b7b45afa27efe35b6a27b632cd45ce
X-GitHub-Login: mindstorms6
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
