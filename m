From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig: 0.14.0 -> 0.14.1
Date: Fri, 23 May 2025 22:06:12 +0000
Message-ID: <410322.patch.d9e4682fd40b@nixpkgs.nixlore.dev>
In-Reply-To: <410322@nixpkgs.nixlore.dev>
References: <410322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410322/commits/d9e4682fd40b988798c91bca24468d9f83230247
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ziglang/zig/compare/0.14.0...0.14.1
Changelog: https://github.com/ziglang/zig/releases/tag/0.14.1
---
 pkgs/development/compilers/zig/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
index 037e5e2d735a..20e2a8f24b2a 100644
--- a/pkgs/development/compilers/zig/default.nix
+++ b/pkgs/development/compilers/zig/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   callPackage,
-  llvmPackages_16,
   llvmPackages_17,
   llvmPackages_18,
   llvmPackages_19,
@@ -17,9 +16,9 @@ let
       llvmPackages = llvmPackages_18;
       hash = "sha256-5qSiTq+UWGOwjDVZMIrAt2cDKHkyNPBSAEjpRQUByFM=";
     };
-    "0.14.0" = {
+    "0.14.1" = {
       llvmPackages = llvmPackages_19;
-      hash = "sha256-VyteIp5ZRt6qNcZR68KmM7CvN2GYf8vj5hP+gHLkuVk=";
+      hash = "sha256-DhVJIY/z12PJZdb5j4dnCRb7k1CmeQVOnayYRP8azDI=";
     };
   } // zigVersions;
 
