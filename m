From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongoose: 3.3.3 -> 3.3.4
Date: Sat, 11 Jan 2025 15:45:58 +0000
Message-ID: <372962.patch.e70ebc824a25@nixpkgs.nixlore.dev>
In-Reply-To: <372962@nixpkgs.nixlore.dev>
References: <372962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372962/commits/e70ebc824a25ef566e53a51c0336ec3be6188459
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoose/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongoose/package.nix b/pkgs/by-name/mo/mongoose/package.nix
index 7e1068164b56..8679c07c1a44 100644
--- a/pkgs/by-name/mo/mongoose/package.nix
+++ b/pkgs/by-name/mo/mongoose/package.nix
@@ -8,11 +8,11 @@
 }:
 
 let
-  suitesparseVersion = "7.7.0";
+  suitesparseVersion = "7.8.3";
 in
 stdenv.mkDerivation {
   pname = "mongoose";
-  version = "3.3.3";
+  version = "3.3.4";
 
   outputs = [
     "bin"
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     owner = "DrTimothyAldenDavis";
     repo = "SuiteSparse";
     rev = "v${suitesparseVersion}";
-    hash = "sha256-wE1DKC0Hn3Q9X1FzKH7Kev26ICNWH0LEKQIQP98AGuo=";
+    hash = "sha256-ai3Xne1ByP2hcM9L236pUyVsVohW6k0BX0DRXPq/jhw=";
   };
 
   nativeBuildInputs = [
