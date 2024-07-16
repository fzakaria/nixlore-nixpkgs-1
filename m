From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshs: format with nixfmt-rfc-style
Date: Tue, 16 Jul 2024 09:39:57 +0000
Message-ID: <327609.patch.40097d591349@nixpkgs.nixlore.dev>
In-Reply-To: <327609@nixpkgs.nixlore.dev>
References: <327609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327609/commits/40097d591349631dbeb4623bb27a704f9e190553
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/sshs/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/sshs/default.nix b/pkgs/development/tools/sshs/default.nix
index 1d8a59b6edfa..878ef841510a 100644
--- a/pkgs/development/tools/sshs/default.nix
+++ b/pkgs/development/tools/sshs/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, testers
-, sshs
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  testers,
+  sshs,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -18,9 +19,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-W6PuwDcb2VAGX7bfeZtr/xNuLRTUCUgTc/KvvUinv7k=";
 
-  passthru.tests.version = testers.testVersion {
-    package = sshs;
-  };
+  passthru.tests.version = testers.testVersion { package = sshs; };
 
   meta = {
     description = "Terminal user interface for SSH";
