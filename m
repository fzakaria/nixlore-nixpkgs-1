From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] superhtml: pin to zig 0.13
Date: Wed, 05 Mar 2025 02:37:09 +0000
Message-ID: <387154.patch.8a35708b84f5@nixpkgs.nixlore.dev>
In-Reply-To: <387154@nixpkgs.nixlore.dev>
References: <387154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387154/commits/8a35708b84f5046b860c0794f3ac9f642fe946f3
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superhtml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superhtml/package.nix b/pkgs/by-name/su/superhtml/package.nix
index 8844a03e9416..eff91d54a5a1 100644
--- a/pkgs/by-name/su/superhtml/package.nix
+++ b/pkgs/by-name/su/superhtml/package.nix
@@ -3,7 +3,7 @@
   callPackage,
   fetchFromGitHub,
   stdenv,
-  zig,
+  zig_0_13,
 }:
 stdenv.mkDerivation rec {
   pname = "superhtml";
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    zig.hook
+    zig_0_13.hook
   ];
 
   postPatch = ''
