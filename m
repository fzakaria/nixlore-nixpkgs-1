From: "koraynilay" <koray.fra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] navidrome: 0.55.1 -> 0.55.2
Date: Sat, 19 Apr 2025 16:58:36 +0000
Message-ID: <400123.patch.0d3475d4c216@nixpkgs.nixlore.dev>
In-Reply-To: <400123@nixpkgs.nixlore.dev>
References: <400123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400123/commits/0d3475d4c216b98f7a9be5b9a24e8372b113f7f9
X-GitHub-Login: koraynilay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also needed to update go build version to 1.24 to support `tool` directive
---
 pkgs/by-name/na/navidrome/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
index bcba1d8a6ad0..079bf6f06cc5 100644
--- a/pkgs/by-name/na/navidrome/package.nix
+++ b/pkgs/by-name/na/navidrome/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGo123Module,
+  buildGo124Module,
   buildPackages,
   fetchFromGitHub,
   fetchNpmDeps,
@@ -16,18 +16,18 @@
   ffmpegSupport ? true,
 }:
 
-buildGo123Module rec {
+buildGo124Module rec {
   pname = "navidrome";
-  version = "0.55.1";
+  version = "0.55.2";
 
   src = fetchFromGitHub {
     owner = "navidrome";
     repo = "navidrome";
     rev = "v${version}";
-    hash = "sha256-BkgHUX2kQ7OMnb9vOIwsQ9eNcqCzekz2IVMtG0IMUaA=";
+    hash = "sha256-RJDWpaB0rdrwLSEjwLIZ7ymvYvFSX4/fIT3xFki3278=";
   };
 
-  vendorHash = "sha256-IF2RaEsuHADnwONrvwbL6KZVrE3bZx1sX03zpmtQZq8=";
+  vendorHash = "sha256-stdYTvYwsu00l5sAW86nBlwnACOfyLbKi7Xn5gdM/7Y=";
 
   npmRoot = "ui";
 
