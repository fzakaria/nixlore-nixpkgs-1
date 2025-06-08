From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yeahwm: switch lesstif to motif
Date: Sun, 08 Jun 2025 03:08:51 +0000
Message-ID: <414901.patch.44c23bb3faee@nixpkgs.nixlore.dev>
In-Reply-To: <414901@nixpkgs.nixlore.dev>
References: <414901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414901/commits/44c23bb3faee1c79f34ca5c6c93b5fa5f891033f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lesstif has been unmaintained for a decade, does not build with gcc 14,
and advises users to use motif instead.
---
 pkgs/by-name/ye/yeahwm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ye/yeahwm/package.nix b/pkgs/by-name/ye/yeahwm/package.nix
index bfa2b3267973..23d87afe438c 100644
--- a/pkgs/by-name/ye/yeahwm/package.nix
+++ b/pkgs/by-name/ye/yeahwm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   installShellFiles,
-  lesstif,
+  motif,
   libX11,
   libXext,
   libXinerama,
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    lesstif
+    motif
     libX11
     libXext
     libXinerama
