From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.78.1 -> 1.80.0
Date: Thu, 13 Feb 2025 10:46:09 +0000
Message-ID: <381711.patch.9f13dc458d9f@nixpkgs.nixlore.dev>
In-Reply-To: <381711@nixpkgs.nixlore.dev>
References: <381711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381711/commits/9f13dc458d9f3cc6a19c37aae4beb8c1a2b9d7b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://tailscale.com/changelog#2025-01-30
(cherry picked from commit 1fca6e7f61986e076c43d9bd7fee9af965d6aeed)
---
 pkgs/by-name/ta/tailscale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index db6b7cd6c25a..6d1f20f3bbff 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  version = "1.78.1";
+  version = "1.80.0";
 in
 buildGo123Module {
   pname = "tailscale";
@@ -31,7 +31,7 @@ buildGo123Module {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-HHLGvxB3MMmmOUNLr2ivouLDO/Lo2FJYRYzoCE2fUDk=";
+    hash = "sha256-wb52Ffoh56EEVToGGK1Rzfb5DHiR2dLxDJRLcUgYhFg=";
   };
 
   patches = [
@@ -43,7 +43,7 @@ buildGo123Module {
     })
   ];
 
-  vendorHash = "sha256-0VB7q9HKd5/QKaWBMpCYycRRiNTWCEjUMc3g3z6agc8=";
+  vendorHash = "sha256-a+d02h0AXqr2FuWRAOUACiYVSpm276onkwKxGSJTL5s=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ makeWrapper ] ++ [
     installShellFiles
