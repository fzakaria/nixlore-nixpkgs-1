From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: 0.4.4 -> 1.5.0
Date: Tue, 16 Jan 2024 07:27:30 +0000
Message-ID: <281279.patch.f07f2ee905ce@nixpkgs.nixlore.dev>
In-Reply-To: <281279@nixpkgs.nixlore.dev>
References: <281279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281279/commits/f07f2ee905ce83ecd480aefb183b852aa4e0481e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 74f52e2c9278..fb3c4e33c3af 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vesktop";
-  version = "0.4.4";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "Vencord";
     repo = "Vesktop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Ot2O5J1wUZAWgdpJNaEUSwtbcNqDdGhzuCtx8Qg+4gg=";
+    hash = "sha256-27998q9wbaNP1xYY+KHTBeJRfR6Q/K0LNdbRb3YHC6c=";
   };
 
   # NOTE: This requires pnpm 8.10.0 or newer
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       pnpmPatch = builtins.toJSON {
         pnpm.supportedArchitectures = {
-          os = [ "linux" ];
+          os = [ "linux" "darwin" ];
           cpu = [ "x64" "arm64" ];
         };
       };
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
       dontBuild = true;
       dontFixup = true;
       outputHashMode = "recursive";
-      outputHash = "sha256-v6ibAcfYgr1VjGK7NUF4DKd5da03mZndPUAnSl++RqE=";
+      outputHash = "sha256-Jzg1RRZXzKjQ41mTXDP7tZOV62nrLpDAN6hQG1JBKjM=";
     };
 
   nativeBuildInputs = [
