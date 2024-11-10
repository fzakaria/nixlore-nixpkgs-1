From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zx: 8.2.1 -> 8.2.2
Date: Sun, 10 Nov 2024 00:28:09 +0000
Message-ID: <354884.patch.851ec0dc6a2c@nixpkgs.nixlore.dev>
In-Reply-To: <354884@nixpkgs.nixlore.dev>
References: <354884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354884/commits/851ec0dc6a2cf595fccc9e0950ea563ca49dfa86
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/zx/compare/8.2.1...8.2.2
Changelog: https://github.com/google/zx/releases/tag/8.2.2
---
 pkgs/by-name/zx/zx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zx/zx/package.nix b/pkgs/by-name/zx/zx/package.nix
index c8b829463720..9a17530733f5 100644
--- a/pkgs/by-name/zx/zx/package.nix
+++ b/pkgs/by-name/zx/zx/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "zx";
-  version = "8.2.1";
+  version = "8.2.2";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "zx";
-    rev = "0f2be5b053b7649fca84c92cd04310b94e297413";
-    hash = "sha256-4shiST6KMWc89AkAv8A5MQJGDWuwyRwOwKHuAVUcbbg=";
+    rev = version;
+    hash = "sha256-7VJ29oB5/518KNafdhELekUGCXW8+KunLnOmn1WpGEc=";
   };
 
-  npmDepsHash = "sha256-IYx0g3Fxi4/iuljo8mDlQtTGHhJilDPXYHC2xe6P5fs=";
+  npmDepsHash = "sha256-SDHorWbiN4x7m+2GcT15M4d4SU3jpbVU0iILnINv3UE=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
