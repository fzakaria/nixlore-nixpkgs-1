From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manifold: 2.5.1-unstable-2024-08-18 -> 2.5.1-unstable-2024-09-06
Date: Thu, 05 Sep 2024 15:01:03 +0000
Message-ID: <339820.patch.c638f2d99ad7@nixpkgs.nixlore.dev>
In-Reply-To: <339820@nixpkgs.nixlore.dev>
References: <339820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339820/commits/c638f2d99ad7d223ec9236dde21e876be5a3a82b
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifold/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 822feef1debf..1fd237fd97f8 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "manifold";
-  version = "2.5.1-unstable-2024-08-18";
+  version = "2.5.1-unstable-2024-09-06";
 
   src = fetchFromGitHub {
     owner = "elalish";
     repo = "manifold";
-    rev = "74e15b1574ebe6ae01d1fd2cffbe75aeeb7b8fab";
-    hash = "sha256-T/uaiHNJvk16XobjJlVbawKJ2ktFaCtI63kTFc6Z5Fc=";
+    rev = "6f009ca13fab71e53f118179742cc2bb40455721";
+    hash = "sha256-McP/Rdxss93YHZcPSSWaRjyGgUiQJ3mZXgzcHWldORU=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_BUILD_TYPE=Release"
     "-DBUILD_SHARED_LIBS=ON"
     "-DMANIFOLD_TEST=ON"
+    "-DMANIFOLD_CROSS_SECTION=ON"
     "-DMANIFOLD_PAR=TBB"
   ];
 
