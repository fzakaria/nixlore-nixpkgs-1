From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackmagic-desktop-video: 14.1a1 -> 14.2a1
Date: Mon, 16 Sep 2024 09:21:14 +0000
Message-ID: <342257.patch.a2f44f1625bb@nixpkgs.nixlore.dev>
In-Reply-To: <342257@nixpkgs.nixlore.dev>
References: <342257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342257/commits/a2f44f1625bbfe12c2b628828502f46e93b1cf6f
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackmagic-desktop-video/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
index a9a0e6b3d893..3ca8d772b622 100644
--- a/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
+++ b/pkgs/by-name/bl/blackmagic-desktop-video/package.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "blackmagic-desktop-video";
-  version = "14.1a1";
+  version = "14.2a1";
 
   buildInputs = [
     autoPatchelfHook
@@ -24,15 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
   src =
     let
       # from the URL the download page where you click the "only download" button is at
-      REFERID = "93b33ad64a244cd5b95ec9d373e8d2e1";
+      REFERID = "b97e55f37a0042fbacd234971d8c93ed";
       # from the URL that the POST happens to, see browser console
-      DOWNLOADID = "0f544a89ce204df6818079a2f18c76a7";
+      DOWNLOADID = "552546307a7c4de29ea6d09a6ca08c90";
     in
     runCommandLocal "${finalAttrs.pname}-${lib.versions.majorMinor finalAttrs.version}-src.tar.gz"
       {
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
-        outputHash = "sha256-1Cv7VQHhHcM53DKa15lJJVJmdiGUHNTYPTbX+VghQOc=";
+        outputHash = "sha256-rfZDL1YvAuMD5u68MMyiT8cERsIHMc9K25lXt7cqrrk=";
 
         impureEnvVars = lib.fetchers.proxyImpureEnvVars;
 
