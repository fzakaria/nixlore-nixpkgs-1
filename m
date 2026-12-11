From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gpu-screen-recorder: 6.2.1 -> 6.2.3
Date: Fri, 11 Dec 2026 15:01:42 +0000
Message-ID: <600847.patch.2e77658a281b@nixpkgs.nixlore.dev>
In-Reply-To: <600847@nixpkgs.nixlore.dev>
References: <600847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600847/commits/2e77658a281b0201555c73a93a285643bae70ede
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 593e203ac06d..8ff573a669c7 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpu-screen-recorder";
-  version = "6.2.1";
+  version = "6.2.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchgit {
     url = "https://repo.dec05eba.com/gpu-screen-recorder";
     tag = finalAttrs.version;
-    hash = "sha256-W3xBAztDEoOG09oyb8ikDVOdCznVDdVfYhykyi5ayNw=";
+    hash = "sha256-zp/WGP9PbngPg+qRMnfBMbbCoiRvM/SIM6NPUgC/5Kk=";
   };
 
   postPatch = ''
