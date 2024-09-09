From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] departure-mono: 1.346 -> 1.350
Date: Mon, 09 Sep 2024 18:21:44 +0000
Message-ID: <340838.patch.4fd4ad6351a9@nixpkgs.nixlore.dev>
In-Reply-To: <340838@nixpkgs.nixlore.dev>
References: <340838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340838/commits/4fd4ad6351a914441c277b26a14ac89408c50ce1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/departure-mono/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/departure-mono/package.nix b/pkgs/by-name/de/departure-mono/package.nix
index a272a79d1ba3..09b1af57d28a 100644
--- a/pkgs/by-name/de/departure-mono/package.nix
+++ b/pkgs/by-name/de/departure-mono/package.nix
@@ -6,12 +6,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "departure-mono";
-  version = "1.346";
+  version = "1.350";
 
   src = fetchzip {
-    url = "https://departuremono.com/assets/DepartureMono-${finalAttrs.version}.zip";
+    url = "https://github.com/rektdeckard/departure-mono/releases/download/v${finalAttrs.version}/DepartureMono-${finalAttrs.version}.zip";
     stripRoot = false;
-    hash = "sha256-xJVVtLnukcWQKVC3QiHvrfIA3W9EYt/iiphbLYT1iMg=";
+    hash = "sha256-MMmS1yjhy50fgMK5h0526YKRfQJuOcEAHqxn9rhUwCc=";
   };
 
   installPhase = ''
@@ -25,6 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    changelog = "https://github.com/rektdeckard/departure-mono/releases/tag/v${finalAttrs.version}";
     description = "Departure Mono is a monospaced pixel font with a lo-fi technical vibe";
     homepage = "https://departuremono.com/";
     license = lib.licenses.ofl;
