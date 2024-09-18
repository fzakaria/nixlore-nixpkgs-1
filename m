From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwru: 1.0.7 -> 1.0.8
Date: Wed, 18 Sep 2024 18:18:59 +0000
Message-ID: <342856.patch.83118d46269c@nixpkgs.nixlore.dev>
In-Reply-To: <342856@nixpkgs.nixlore.dev>
References: <342856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342856/commits/83118d46269cf19f31af79e2230b32a63fc132cd
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cilium/pwru/compare/v1.0.7...v1.0.8
---
 pkgs/by-name/pw/pwru/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pw/pwru/package.nix b/pkgs/by-name/pw/pwru/package.nix
index f4d601ca9654..1b83c51649a4 100644
--- a/pkgs/by-name/pw/pwru/package.nix
+++ b/pkgs/by-name/pw/pwru/package.nix
@@ -1,19 +1,19 @@
 { lib
-, buildGoModule
+, buildGo123Module
 , fetchFromGitHub
 , clang
 , libpcap
 }:
 
-buildGoModule rec {
+buildGo123Module rec {
   pname = "pwru";
-  version = "1.0.7";
+  version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "pwru";
     rev = "v${version}";
-    hash = "sha256-BjiFuM06YDlPyB578p2hweBay+4z0bOn7fUoxSvrDY8=";
+    hash = "sha256-HK8t+IaeFLuyqUTuVSShbO426uaFyZcr+jZyz0wo4jw=";
   };
 
   vendorHash = null;
