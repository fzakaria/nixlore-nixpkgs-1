From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ko: 0.17.1 -> 0.18.0
Date: Mon, 12 May 2025 21:08:40 +0000
Message-ID: <406571.patch.6b587b1623d8@nixpkgs.nixlore.dev>
In-Reply-To: <406571@nixpkgs.nixlore.dev>
References: <406571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406571/commits/6b587b1623d80807514d809199cc7758de7851f1
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ko-build/ko/compare/refs/tags/v0.17.1...refs/tags/v0.18.0

Changelog: https://github.com/ko-build/ko/releases/tag/v0.18.0
---
 pkgs/by-name/ko/ko/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ko/ko/package.nix b/pkgs/by-name/ko/ko/package.nix
index 0ad274bba87b..4f366d7b20a9 100644
--- a/pkgs/by-name/ko/ko/package.nix
+++ b/pkgs/by-name/ko/ko/package.nix
@@ -1,24 +1,23 @@
 {
   lib,
-  # broken with go 1.24 for some reason
-  buildGo123Module,
+  buildGoModule,
   fetchFromGitHub,
   gitMinimal,
   installShellFiles,
 }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "ko";
-  version = "0.17.1";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "ko-build";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-OQtYyokARrjaf0MWQ0sMqJPb+C5pRkKFumAmtxS4SBo=";
+    hash = "sha256-fAdogzNCuz8vHWF1UOFmDKSRXbNvY5knKIhfJzXNGzw=";
   };
 
-  vendorHash = "sha256-YQggwX6fUsfZMM+GdgeNAIHkfX84FMF84xHsP/SNiS4=";
+  vendorHash = "sha256-R+vGG2u/unXffD/9Aq065zR7Xq9KEWZl4llYFxR0HLU=";
 
   nativeBuildInputs = [ installShellFiles ];
 
