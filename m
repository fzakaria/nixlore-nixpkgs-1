From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jujutsu: 0.26.0 -> 0.27.0
Date: Thu, 06 Mar 2025 01:33:31 +0000
Message-ID: <387469.patch.f85fe2b15d63@nixpkgs.nixlore.dev>
In-Reply-To: <387469@nixpkgs.nixlore.dev>
References: <387469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387469/commits/f85fe2b15d63170ad3d91a3a885e508df7e5a5ae
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jj-vcs/jj/compare/refs/tags/v0.26.0...refs/tags/v0.27.0

Changelog: https://github.com/jj-vcs/jj/blob/v0.27.0/CHANGELOG.md
---
 pkgs/by-name/ju/jujutsu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 10f08174a88c..8244fc9b029a 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -21,7 +21,7 @@
 }:
 
 let
-  version = "0.26.0";
+  version = "0.27.0";
 in
 
 rustPlatform.buildRustPackage {
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage {
     owner = "jj-vcs";
     repo = "jj";
     tag = "v${version}";
-    hash = "sha256-jGy+0VDxQrgNhj+eX06FRhPP31V8QZVAM4j4yBosAGE=";
+    hash = "sha256-fBgJrSglH46+NHu3spk5mC51ASDHWnOoW6veKZ0R2YA=";
   };
 
   useFetchCargoVendor = true;
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage {
     ./libgit2-1.9.0.patch
   ];
 
-  cargoHash = "sha256-CtyRekrbRwUvQq2HsFwNo46RCDEGwy9e4ZU8/TwGxSU=";
+  cargoHash = "sha256-35DJdAUXc2gb/EXECScwinSzzp7uaxFbUxedjqRGfj8=";
 
   nativeBuildInputs = [
     installShellFiles
