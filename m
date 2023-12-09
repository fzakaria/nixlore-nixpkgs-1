From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] decent-sampler: init at 1.9.8
Date: Sat, 09 Dec 2023 03:34:42 +0000
Message-ID: <273058.patch.f14f5e8bbff6@nixpkgs.nixlore.dev>
In-Reply-To: <273058@nixpkgs.nixlore.dev>
References: <273058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273058/commits/f14f5e8bbff668f80e1e9cea1863833a95976dce
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/decent-sampler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/decent-sampler/package.nix b/pkgs/by-name/ds/decent-sampler/package.nix
index 02a0518fa55f..d44135dae5c0 100644
--- a/pkgs/by-name/ds/decent-sampler/package.nix
+++ b/pkgs/by-name/ds/decent-sampler/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "decent-sampler";
-  version = "1.9.4";
+  version = "1.9.8";
 
   decent-sampler = stdenv.mkDerivation {
     inherit pname version;
@@ -31,7 +31,7 @@ let
 in
 
 buildFHSEnv {
-    inherit pname version;
+  inherit pname version;
 
   targetPkgs = pkgs: [
     decent-sampler
