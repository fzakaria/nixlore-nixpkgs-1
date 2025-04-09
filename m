From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whitebox-tools: Use new apple-sdk pattern.
Date: Wed, 09 Apr 2025 22:24:44 +0000
Message-ID: <397505.patch.488ea0f7e501@nixpkgs.nixlore.dev>
In-Reply-To: <397505@nixpkgs.nixlore.dev>
References: <397505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397505/commits/488ea0f7e5014499d078dcd524b148fba7258e7a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format with nixfmt tool.
---
 pkgs/by-name/wh/whitebox-tools/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whitebox-tools/package.nix b/pkgs/by-name/wh/whitebox-tools/package.nix
index 24be5ebeb558..ca3d0dad486c 100644
--- a/pkgs/by-name/wh/whitebox-tools/package.nix
+++ b/pkgs/by-name/wh/whitebox-tools/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   cmake,
   rustPlatform,
   pkg-config,
@@ -9,7 +8,6 @@
   gtk3,
   glib,
   openssl,
-  Security,
   nix-update-script,
 }:
 
@@ -32,7 +30,7 @@ rustPlatform.buildRustPackage rec {
     glib
     gtk3
     openssl
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Security;
+  ];
 
   nativeBuildInputs = [
     cmake
