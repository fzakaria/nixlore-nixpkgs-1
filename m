From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: 2.0.3 -> 2.0.4
Date: Thu, 08 Aug 2024 21:42:22 +0000
Message-ID: <333310.patch.cf0c033677eb@nixpkgs.nixlore.dev>
In-Reply-To: <333310@nixpkgs.nixlore.dev>
References: <333310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333310/commits/cf0c033677ebdbd6f03605451887b015d0d03c5a
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/numtide/treefmt/releases/tag/v2.0.4
---
 pkgs/by-name/tr/treefmt2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treefmt2/package.nix b/pkgs/by-name/tr/treefmt2/package.nix
index b830c724ef7c..82afb1ef10ae 100644
--- a/pkgs/by-name/tr/treefmt2/package.nix
+++ b/pkgs/by-name/tr/treefmt2/package.nix
@@ -1,16 +1,16 @@
 { lib, buildGoModule, fetchFromGitHub }:
 buildGoModule rec {
   pname = "treefmt";
-  version = "2.0.3";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "numtide";
     repo = "treefmt";
     rev = "v${version}";
-    hash = "sha256-aTZBI4D0ZZ59CU1tS1EzszZzlqeUOmiA9bnOohqq7M0=";
+    hash = "sha256-ip8XEk2QhQZfCegj5J0YFAUWL+vHPtVgcGib+jblP1I=";
   };
 
-  vendorHash = "sha256-rjdGNfR2DpLZCzL/+3xiZ7gGDd4bPyBT5qMCO+NyWbg=";
+  vendorHash = "sha256-TidnseiAGbBf43C2koUdz9l5qM7b5++hwy12oLnCUu8=";
 
   subPackages = [ "." ];
 
