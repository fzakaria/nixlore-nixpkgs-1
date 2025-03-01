From: "Albert Ilagan" <me@albertilagan.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heimdall-proxy: 0.15.5 -> 0.15.7
Date: Sat, 01 Mar 2025 13:59:23 +0000
Message-ID: <386100.patch.8f975084496a@nixpkgs.nixlore.dev>
In-Reply-To: <386100@nixpkgs.nixlore.dev>
References: <386100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386100/commits/8f975084496afc92030d1362a06c358218bf7056
X-GitHub-Login: albertilagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall-proxy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
index 774008723724..ba67e4428317 100644
--- a/pkgs/by-name/he/heimdall-proxy/package.nix
+++ b/pkgs/by-name/he/heimdall-proxy/package.nix
@@ -1,12 +1,12 @@
 {
   fetchFromGitHub,
-  buildGoModule,
+  buildGo124Module,
   lib,
 }:
 let
-  version = "0.15.5";
+  version = "0.15.7";
 in
-buildGoModule {
+buildGo124Module {
   pname = "heimdall-proxy";
 
   inherit version;
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "dadrus";
     repo = "heimdall";
     tag = "v${version}";
-    hash = "sha256-tVWdxhdHr8HvestvGbyfstSagzwIB35Uub+9X64tTAA=";
+    hash = "sha256-vHPojkcKW3CfPavhN8s6frio46qvv0M2Ujq0bHW+VJs=";
   };
 
-  vendorHash = "sha256-DkqM/zkatYskXQl+MOWJX3PkZGHCqyXZ0v/EEJUS3cA=";
+  vendorHash = "sha256-hoQYMDEEwT5g8CJBT3AGDzmv/A65DLVcS79VS/CgL8k=";
 
   tags = [ "sqlite" ];
 
