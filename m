From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bootc: add composefs support
Date: Fri, 08 Nov 2024 14:15:33 +0000
Message-ID: <354498.patch.3534991cf8db@nixpkgs.nixlore.dev>
In-Reply-To: <354498@nixpkgs.nixlore.dev>
References: <354498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354498/commits/3534991cf8db4988ddecc0b3a8e89b0f53f57179
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bootc/package.nix b/pkgs/by-name/bo/bootc/package.nix
index 164f428b4830..407864291e4d 100644
--- a/pkgs/by-name/bo/bootc/package.nix
+++ b/pkgs/by-name/bo/bootc/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   openssl,
   glib,
-  ostree,
+  ostree-full,
   versionCheckHook,
 }:
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
     zstd
     openssl
     glib
-    ostree
+    ostree-full
   ];
 
   nativeInstallCheckInputs = [
