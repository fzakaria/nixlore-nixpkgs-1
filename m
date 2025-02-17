From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arouteserver: 1.23.1 -> 1.23.2
Date: Mon, 17 Feb 2025 08:22:12 +0000
Message-ID: <382772.patch.cd6ecaf321c6@nixpkgs.nixlore.dev>
In-Reply-To: <382772@nixpkgs.nixlore.dev>
References: <382772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382772/commits/cd6ecaf321c63ac067ef66d41e154b7a81082a2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7516283004a4a9a8bc3ca5737a650684ae39a5d5)
---
 pkgs/by-name/ar/arouteserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
index 19f6df88a431..4f37d09e6b84 100644
--- a/pkgs/by-name/ar/arouteserver/package.nix
+++ b/pkgs/by-name/ar/arouteserver/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "arouteserver";
-  version = "1.23.1";
+  version = "1.23.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pierky";
     repo = "arouteserver";
-    rev = "v${version}";
-    hash = "sha256-EZOBMDBsxbuVzzjQWU8V4n3gcLkRQxCq2eVK/Tyko4E=";
+    tag = "v${version}";
+    hash = "sha256-qPU1eBEAlF6wcI1KEBtSuf0a+pKsqoCN0mtAPjIr+0c=";
   };
 
   postPatch = ''
