From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_vapoursynth-bestsource:_11_=E2=86=92_12?=
Date: Fri, 27 Jun 2025 06:05:00 +0000
Message-ID: <420438.patch.3ac603d4ef19@nixpkgs.nixlore.dev>
In-Reply-To: <420438@nixpkgs.nixlore.dev>
References: <420438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420438/commits/3ac603d4ef1947405457edddd0a3b1e91841c37a
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vapoursynth/bestsource/releases/tag/R12
---
 pkgs/by-name/va/vapoursynth-bestsource/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/vapoursynth-bestsource/package.nix b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
index 965f7aa071a3..f0484b8b7048 100644
--- a/pkgs/by-name/va/vapoursynth-bestsource/package.nix
+++ b/pkgs/by-name/va/vapoursynth-bestsource/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vapoursynth-bestsource";
-  version = "11";
+  version = "12";
 
   outputs = [
     "out"
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vapoursynth";
     repo = "bestsource";
     tag = "R${finalAttrs.version}";
-    hash = "sha256-/hRjo7MQhm/ANUC38p9btOO5ek4Q6IaeKtcSbTzD3BQ=";
+    hash = "sha256-cLEPu1PDsATCHohj2/RDob0DO8pRGQ7PT6J2Xmar+VQ=";
   };
 
   nativeBuildInputs = [
