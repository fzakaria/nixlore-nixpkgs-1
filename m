From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.76.3 -> 1.76.6
Date: Thu, 07 Nov 2024 05:46:28 +0000
Message-ID: <354143.patch.acd9547b5f85@nixpkgs.nixlore.dev>
In-Reply-To: <354143@nixpkgs.nixlore.dev>
References: <354143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354143/commits/acd9547b5f85007dc3243a2e55e252ac4554538e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93e10d489ac7a67089b8fbfd9dc2b77a44c16d1a)
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 9dab6e8c8531..81fd3e1a6115 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "1.76.3";
+  version = "1.76.6";
 in
 buildGo123Module {
   pname = "tailscale";
@@ -24,7 +24,7 @@ buildGo123Module {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-bSMtBIIpLVbADjHBojeO7VM/Ny+aWM1bz29ZuhOvjRY=";
+    hash = "sha256-c44Fz/cYGN2nsjlaKln8ozjjS5jHSO/X9RMnHa37tJM=";
   };
 
   patches = [
