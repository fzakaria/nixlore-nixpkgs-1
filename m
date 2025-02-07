From: "Louis Thevenet" <louis.tvnt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] patchy: 1.2.7 -> 1.3.0
Date: Fri, 07 Feb 2025 18:16:53 +0000
Message-ID: <380161.patch.3a9f90440c01@nixpkgs.nixlore.dev>
In-Reply-To: <380161@nixpkgs.nixlore.dev>
References: <380161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380161/commits/3a9f90440c016aa6758682f756ac81e9309292f9
X-GitHub-Login: nickpnevmati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 86d9ea0c97e776e38b1e5454dc9b33178cc49bb9)
---
 pkgs/by-name/pa/patchy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/patchy/package.nix b/pkgs/by-name/pa/patchy/package.nix
index bdc1092408f5..8894e1ffa10c 100644
--- a/pkgs/by-name/pa/patchy/package.nix
+++ b/pkgs/by-name/pa/patchy/package.nix
@@ -6,7 +6,7 @@
   versionCheckHook,
 }:
 let
-  version = "1.2.7";
+  version = "1.3.0";
 in
 rustPlatform.buildRustPackage {
   pname = "patchy";
@@ -16,9 +16,9 @@ rustPlatform.buildRustPackage {
     owner = "nik-rev";
     repo = "patchy";
     tag = "v${version}";
-    hash = "sha256-Npb+qcguxZAvWggJC5NtxCeUCU/nOtjCbK5gfkDTkfw=";
+    hash = "sha256-7WAdfbnvsmaD8fMCJQ8dQenCDmLLxjVTj2DGcAhMxcg=";
   };
-  cargoHash = "sha256-vtKIDmfKSSZjorIGQ13OYrdmzabS5//j2/n7kJC9O7k=";
+  cargoHash = "sha256-sBAGZbPuCt3p8yuUmJqQA7TYMCWOn7F2FkITZpyY9kQ=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
