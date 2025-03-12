From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zx: 8.4.0 -> 8.4.1
Date: Wed, 12 Mar 2025 14:50:09 +0000
Message-ID: <389250.patch.39ea0e6aa57f@nixpkgs.nixlore.dev>
In-Reply-To: <389250@nixpkgs.nixlore.dev>
References: <389250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389250/commits/39ea0e6aa57f15155213ab4a204210eb3b7eec9e
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/zx/compare/8.4.0...8.4.1
Changelog: https://github.com/google/zx/releases/tag/8.4.1
---
 pkgs/by-name/zx/zx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zx/zx/package.nix b/pkgs/by-name/zx/zx/package.nix
index 49befe36a00c..a0dd9812b37e 100644
--- a/pkgs/by-name/zx/zx/package.nix
+++ b/pkgs/by-name/zx/zx/package.nix
@@ -30,16 +30,16 @@ let
 in
 buildNpmPackage rec {
   pname = "zx";
-  version = "8.4.0";
+  version = "8.4.1";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "zx";
     rev = version;
-    hash = "sha256-SzAyj7CrZndV1SD7QBVSqtoXOw95a6CboYkkvXEigV4=";
+    hash = "sha256-jajkHUz+3ujKXbcsfN7y3pwHqAofTgdQHEC29srzs1M=";
   };
 
-  npmDepsHash = "sha256-+X9UqfzFGyH4n3gACUBXLA7Bk6M8PfLE68A/TET42Ig=";
+  npmDepsHash = "sha256-OZuJ5akf6l+aVfoPNfYjWDLt1kUgZJv0qMpK/uiRl2Y=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
