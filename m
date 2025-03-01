From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convmv: 2.05 -> 2.06
Date: Sat, 01 Mar 2025 00:46:12 +0000
Message-ID: <385956.patch.aa332bbbdc5a@nixpkgs.nixlore.dev>
In-Reply-To: <385956@nixpkgs.nixlore.dev>
References: <385956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385956/commits/aa332bbbdc5abc1daf6c688977377e9c5b98b885
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convmv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/convmv/package.nix b/pkgs/by-name/co/convmv/package.nix
index e89b4250ead3..9d5be76625fe 100644
--- a/pkgs/by-name/co/convmv/package.nix
+++ b/pkgs/by-name/co/convmv/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "convmv";
-  version = "2.05";
+  version = "2.06";
 
   outputs = [
     "out"
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://www.j3e.de/linux/convmv/convmv-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ts9xAPRGUoS0XBRTmpb+BlGW1hmGyUs+rQLyUEgiZ54=";
+    hash = "sha256-36UPh+eZBT/J2rkvOcHeqkVKSl4yO9GJp/BxWGDrgGU=";
   };
 
   strictDeps = true;
