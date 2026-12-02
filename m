From: "Ricardson" <ricardsonwilliams@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openmono: 1.001 -> 1.002
Date: Wed, 02 Dec 2026 21:23:16 +0000
Message-ID: <596814.patch.17259017ddde@nixpkgs.nixlore.dev>
In-Reply-To: <596814@nixpkgs.nixlore.dev>
References: <596814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596814/commits/17259017dddeb994a202dcd718a1d15cbd7f4d54
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmono-kinky/package.nix | 2 +-
 pkgs/by-name/op/openmono-nerd/package.nix  | 2 +-
 pkgs/by-name/op/openmono/package.nix       | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openmono-kinky/package.nix b/pkgs/by-name/op/openmono-kinky/package.nix
index 940531f24174..ef883de64d01 100644
--- a/pkgs/by-name/op/openmono-kinky/package.nix
+++ b/pkgs/by-name/op/openmono-kinky/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMonoKinky-${finalAttrs.version}.zip";
-    hash = "sha256-sFRHL2l3DaDcaHwc+PfP/v/1cCXcESNc/uNlclV4p5Y=";
+    hash = "sha256-OdCqTxsx7xfUetr6laDHYAVgWH7rgzrfztL78kV4xCU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openmono-nerd/package.nix b/pkgs/by-name/op/openmono-nerd/package.nix
index 761d40ed8a0e..eace041b472c 100644
--- a/pkgs/by-name/op/openmono-nerd/package.nix
+++ b/pkgs/by-name/op/openmono-nerd/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMonoNerd-${finalAttrs.version}.zip";
-    hash = "sha256-HOQfwJ7BgCROzBwV0B2it1X+SRKMR5ZLiiPnYx3A5mc=";
+    hash = "sha256-d+y+P6KSSFQ7Z5+KnbsWcHB0ND3+BvtCvSM/tdEVSeo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openmono/package.nix b/pkgs/by-name/op/openmono/package.nix
index cc940b518c37..5f9b31282857 100644
--- a/pkgs/by-name/op/openmono/package.nix
+++ b/pkgs/by-name/op/openmono/package.nix
@@ -11,7 +11,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "openmono";
-  version = "1.001";
+  version = "1.002";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/anomalyco/openmono/releases/download/v${finalAttrs.version}/OpenMono-${finalAttrs.version}.zip";
-    hash = "sha256-lDK1CMseeoOSYmFuaWfFjNr88Y0e9tukbRGsNpVjdHc=";
+    hash = "sha256-KwfTgROJPYysY5irBdJ/Ngq1BdCkE+sYNN8No97RYTs=";
   };
 
   nativeBuildInputs = [
