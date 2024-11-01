From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwru: 1.0.8 -> 1.0.9
Date: Fri, 01 Nov 2024 15:36:29 +0000
Message-ID: <352900.patch.a118474ed739@nixpkgs.nixlore.dev>
In-Reply-To: <352900@nixpkgs.nixlore.dev>
References: <352900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352900/commits/a118474ed739146c6948cf290ecfa04fb81c590f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cilium/pwru/compare/v1.0.8...v1.0.9
---
 pkgs/by-name/pw/pwru/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pw/pwru/package.nix b/pkgs/by-name/pw/pwru/package.nix
index 1b83c51649a4..33012d43aa26 100644
--- a/pkgs/by-name/pw/pwru/package.nix
+++ b/pkgs/by-name/pw/pwru/package.nix
@@ -1,19 +1,19 @@
 { lib
-, buildGo123Module
+, buildGoModule
 , fetchFromGitHub
 , clang
 , libpcap
 }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "pwru";
-  version = "1.0.8";
+  version = "1.0.9";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "pwru";
     rev = "v${version}";
-    hash = "sha256-HK8t+IaeFLuyqUTuVSShbO426uaFyZcr+jZyz0wo4jw=";
+    hash = "sha256-3lIKbzwPX6okJT9CeErX5/innUK3VqnnbWPpvlSN+6U=";
   };
 
   vendorHash = null;
