From: "adamjhf" <git@freeth.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss-language-server: v0.14.1 -> v0.14.4
Date: Sat, 15 Feb 2025 06:35:03 +0000
Message-ID: <382242.patch.8aebc9c281b6@nixpkgs.nixlore.dev>
In-Reply-To: <382242@nixpkgs.nixlore.dev>
References: <382242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382242/commits/8aebc9c281b640da89321956f90e1d55d59a2099
X-GitHub-Login: adamjhf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss-language-server/package.nix b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
index 63746aa22028..287908ce87fe 100644
--- a/pkgs/by-name/ta/tailwindcss-language-server/package.nix
+++ b/pkgs/by-name/ta/tailwindcss-language-server/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "0.14.1";
+  version = "0.14.4";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "tailwindcss-language-server";
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tailwindlabs";
     repo = "tailwindcss-intellisense";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8hP61zBsNWolA60yzSBb+fPlRuHCTvRfnC1DduB4KkA=";
+    hash = "sha256-ZSKvD0OnI+/i5MHHlrgYbcaa8g95fVwjb2oryaEParQ=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
       pnpmWorkspaces
       prePnpmInstall
       ;
-    hash = "sha256-bxapagJcVPFxtKUuS4ATKr6rpAaDIFiccSANG0p3Ybc=";
+    hash = "sha256-f7eNBQl6/qLE7heoCFnYpjq57cjZ9pwT9Td4WmY1oag=";
   };
 
   nativeBuildInputs = [
