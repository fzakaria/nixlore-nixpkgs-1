From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] opencl-clhpp: adopt
Date: Fri, 21 Feb 2025 21:59:22 +0000
Message-ID: <384056.patch.761a8d733650@nixpkgs.nixlore.dev>
In-Reply-To: <384056@nixpkgs.nixlore.dev>
References: <384056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384056/commits/761a8d73365010faf52e8664e80031fe26a3a42c
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-clhpp/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clhpp/package.nix b/pkgs/by-name/op/opencl-clhpp/package.nix
index d6d3047a23ae..0e4c23163b50 100644
--- a/pkgs/by-name/op/opencl-clhpp/package.nix
+++ b/pkgs/by-name/op/opencl-clhpp/package.nix
@@ -32,10 +32,11 @@ stdenv.mkDerivation rec {
     "-DBUILD_TESTS=OFF"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "OpenCL Host API C++ bindings";
     homepage = "http://github.khronos.org/OpenCL-CLHPP/";
-    license = licenses.mit;
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.xokdvium ];
+    platforms = lib.platforms.unix;
   };
 }
