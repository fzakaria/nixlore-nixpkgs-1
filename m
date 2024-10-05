From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] tailscale: 1.72.0 -> 1.72.1
Date: Sat, 05 Oct 2024 20:12:23 +0000
Message-ID: <346724.patch.e4231d554110@nixpkgs.nixlore.dev>
In-Reply-To: <346724@nixpkgs.nixlore.dev>
References: <346724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346724/commits/e4231d5541108c5cfd7843ea88fd1087fe72dc71
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://tailscale.com/changelog#2024-08-22
(cherry picked from commit eb19b36ec45caf14e9fe5026d3970d89c03ced69)
---
 pkgs/servers/tailscale/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 81879ee95c61..91740df4ba55 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  version = "1.72.0";
+  version = "1.72.1";
 in
 buildGoModule {
   pname = "tailscale";
@@ -24,7 +24,7 @@ buildGoModule {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-PFXXd5ToBbvuGl+u4nEAHy1F696lxHD3PrPJ3Tpb+eg=";
+    hash = "sha256-b1o3UHotVs5/+cpMx9q8bvt6BSM2QamLDUNyBNfb58A=";
   };
 
   patches = [
