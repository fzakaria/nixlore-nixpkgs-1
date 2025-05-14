From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bwa: unstable-2022-09-23 -> 0.7.19 (r1273)
Date: Wed, 14 May 2025 08:57:02 +0000
Message-ID: <406980.patch.d6c4a8a4e540@nixpkgs.nixlore.dev>
In-Reply-To: <406980@nixpkgs.nixlore.dev>
References: <406980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406980/commits/d6c4a8a4e54045f2d6e462f32a3ac860ac0451b6
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bw/bwa/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bw/bwa/package.nix b/pkgs/by-name/bw/bwa/package.nix
index c306c2755d7e..5ee4d19b3f99 100644
--- a/pkgs/by-name/bw/bwa/package.nix
+++ b/pkgs/by-name/bw/bwa/package.nix
@@ -5,15 +5,15 @@
   zlib,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "bwa";
-  version = "unstable-2022-09-23";
+  version = "0.7.19";
 
   src = fetchFromGitHub {
     owner = "lh3";
     repo = "bwa";
-    rev = "139f68fc4c3747813783a488aef2adc86626b01b";
-    hash = "sha256-8u35lTK6gBKeapYoIkG9MuJ/pyy/HFA2OiPn+Ml2C6c=";
+    tag = "v${version}";
+    hash = "sha256-o3+7kf+49mnRn5PjtdOiAaI9VK1cyT9p5QUSQ/W4GxI=";
   };
 
   buildInputs = [ zlib ];
