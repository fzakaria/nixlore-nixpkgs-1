From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.80.2 -> 1.80.3
Date: Tue, 04 Mar 2025 21:33:07 +0000
Message-ID: <387107.patch.599808056ec5@nixpkgs.nixlore.dev>
In-Reply-To: <387107@nixpkgs.nixlore.dev>
References: <387107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387107/commits/599808056ec5e6d4ab419c9bc70a954a4eb1fefa
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.80.2...v1.80.3

Changelog: https://github.com/tailscale/tailscale/releases/tag/v1.80.3
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 09543aff6e65..8598867513ec 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  version = "1.80.2";
+  version = "1.80.3";
 in
 buildGoModule {
   pname = "tailscale";
@@ -37,7 +37,7 @@ buildGoModule {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-5HGY9hVSnzqmAdXNJdQ+ZvsK/PmyZ94201UHlHclQE8=";
+    hash = "sha256-UOz2EAUlYZx2XBzw8hADO0ti9bgwz19MTg60rSefSB8=";
   };
 
   patches = [
