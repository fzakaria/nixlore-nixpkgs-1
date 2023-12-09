From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] decent-sampler: init at 1.9.4
Date: Sat, 09 Dec 2023 03:34:41 +0000
Message-ID: <273058.patch.06f25da6bfa7@nixpkgs.nixlore.dev>
In-Reply-To: <273058@nixpkgs.nixlore.dev>
References: <273058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273058/commits/06f25da6bfa7ec4b9073478d34e60233f7f74a04
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/decent-sampler/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ds/decent-sampler/package.nix b/pkgs/by-name/ds/decent-sampler/package.nix
index 476facea0c83..02a0518fa55f 100644
--- a/pkgs/by-name/ds/decent-sampler/package.nix
+++ b/pkgs/by-name/ds/decent-sampler/package.nix
@@ -9,7 +9,7 @@
 , }:
 
 let
-  pname = "decent-sampler-unwrapped";
+  pname = "decent-sampler";
   version = "1.9.4";
 
   decent-sampler = stdenv.mkDerivation {
@@ -31,8 +31,7 @@ let
 in
 
 buildFHSEnv {
-    inherit version;
-  name = "decent-sampler";
+    inherit pname version;
 
   targetPkgs = pkgs: [
     decent-sampler
