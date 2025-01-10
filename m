From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snyk: 1.1294.0 -> 1.1295.0
Date: Fri, 10 Jan 2025 05:44:50 +0000
Message-ID: <372562.patch.0628d7fcc97f@nixpkgs.nixlore.dev>
In-Reply-To: <372562@nixpkgs.nixlore.dev>
References: <372562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372562/commits/0628d7fcc97f277cf29a21dcbb6e5e038756e959
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/sn/snyk/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sn/snyk/package.nix b/pkgs/by-name/sn/snyk/package.nix
index b3c90d76ea1b..89f73e4ffd9d 100644
--- a/pkgs/by-name/sn/snyk/package.nix
+++ b/pkgs/by-name/sn/snyk/package.nix
@@ -2,14 +2,13 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  stdenv,
   testers,
   snyk,
   nodejs_20,
 }:
 
 let
-  version = "1.1294.0";
+  version = "1.1295.0";
 in
 buildNpmPackage {
   pname = "snyk";
@@ -19,10 +18,10 @@ buildNpmPackage {
     owner = "snyk";
     repo = "cli";
     tag = "v${version}";
-    hash = "sha256-AO36b3VWdklfMjSEE3JMZUVS1KmBSra2xX6hqlf3OUM=";
+    hash = "sha256-KFSEnNO1K1dAU8IIrWMOXtgoRmCaGeHdEUtU+bHjIOk=";
   };
 
-  npmDepsHash = "sha256-xGRmZyDXZVuFdpT1LcSLBh9bY86rOjGvVjyCt9PSigg=";
+  npmDepsHash = "sha256-RuIavwtTbgo5Ni7oGH2i5VAcVxfS4wKKSX6qHD8CHIw=";
 
   postPatch = ''
     substituteInPlace package.json \
