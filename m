From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript: 5.8.2 -> 5.8.3
Date: Mon, 14 Apr 2025 23:53:53 +0000
Message-ID: <398716.patch.d0552c2477fe@nixpkgs.nixlore.dev>
In-Reply-To: <398716@nixpkgs.nixlore.dev>
References: <398716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398716/commits/d0552c2477fe55df1a51a9ffe3c8b2d3e2f34aa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
index e95c9e79d893..9f4ca3d5ad14 100644
--- a/pkgs/by-name/ty/typescript/package.nix
+++ b/pkgs/by-name/ty/typescript/package.nix
@@ -8,20 +8,20 @@
 
 buildNpmPackage rec {
   pname = "typescript";
-  version = "5.8.2";
+  version = "5.8.3";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "TypeScript";
     rev = "v${version}";
-    hash = "sha256-fOA5IblxUd+C9ST3oI8IUmTTRL3exC63MPqW5hoWN0M=";
+    hash = "sha256-/XxjZO/pJLLAvsP7x4TOC+XDbOOR+HHmdpn+8qP77L8=";
   };
 
   patches = [
     ./disable-dprint-dstBundler.patch
   ];
 
-  npmDepsHash = "sha256-ytdkxIjAd3UsU90o9IFZa5lGEv39zblBmgTTseVRGKQ=";
+  npmDepsHash = "sha256-/LkIqwuG0px/vbif9mVL9lHpv5KX8SaS7fD+4wiNaIA=";
 
   passthru.tests = {
     version = testers.testVersion {
