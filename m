From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soapysdr: 0.8.1 -> 0.8.1-unstable-2025-03-30
Date: Thu, 10 Apr 2025 14:20:47 +0000
Message-ID: <397688.patch.504f6af85392@nixpkgs.nixlore.dev>
In-Reply-To: <397688@nixpkgs.nixlore.dev>
References: <397688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397688/commits/504f6af85392470e5ed8b9508ad727d5df4390b6
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/soapysdr/default.nix | 6 +++---
 pkgs/by-name/so/soapyremote/package.nix      | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/radio/soapysdr/default.nix b/pkgs/applications/radio/soapysdr/default.nix
index 115945657121..02d915ffa202 100644
--- a/pkgs/applications/radio/soapysdr/default.nix
+++ b/pkgs/applications/radio/soapysdr/default.nix
@@ -18,7 +18,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "soapysdr";
   # Don't forget to change passthru.abiVersion
-  version = "0.8.1-unstable-2024-12-22";
+  version = "0.8.1-unstable-2025-03-30-03";
 
   src = fetchFromGitHub {
     owner = "pothosware";
@@ -26,8 +26,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Instead of applying several patches for Python 3.12 compat, just take the latest, from:
     # use old get python lib for v2 (#437)
-    rev = "309335ec6a52eb712387ed025d705a3c0f7a1e24";
-    hash = "sha256-a9414gX4fUAPQaKKqrWgSlFHZH0BWqbgHzhVCKnIn2M=";
+    rev = "fbf9f3c328868f46029284716df49095ab7b99a6";
+    hash = "sha256-W4915c6hV/GR5PZRRXZJW3ERsZmQQQ08EA9wYp2tAVk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/so/soapyremote/package.nix b/pkgs/by-name/so/soapyremote/package.nix
index 7fe21410cf50..b500b85c2da2 100644
--- a/pkgs/by-name/so/soapyremote/package.nix
+++ b/pkgs/by-name/so/soapyremote/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "0.5.2";
+  version = "0.5.2-unstable-2024-01-24";
 
 in
 stdenv.mkDerivation {
@@ -18,8 +18,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "pothosware";
     repo = "SoapyRemote";
-    rev = "soapy-remote-${version}";
-    sha256 = "124sy9v08fm51ds1yzrxspychn34y0rl6y48mzariianazvzmfax";
+    rev = "54caa5b2af348906607c5516a112057650d0873d";
+    sha256 = "sha256-uekElbcbX2P5TEufWEoP6tgUM/4vxgSQZu8qaBCSo18=";
   };
 
   nativeBuildInputs = [ cmake ];
