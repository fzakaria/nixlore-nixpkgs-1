From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.82.0 -> 1.82.5
Date: Fri, 18 Apr 2025 20:36:45 +0000
Message-ID: <399849.patch.559fb1d75b99@nixpkgs.nixlore.dev>
In-Reply-To: <399849@nixpkgs.nixlore.dev>
References: <399849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399849/commits/559fb1d75b998c5eec13743fc6bdc132167b1904
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tailscale/tailscale/compare/v1.82.0...v1.82.5

Changelog: https://github.com/tailscale/tailscale/releases/tag/v1.82.5
---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 706e29f931fb..03265b7bf6fc 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "1.82.0";
+  version = "1.82.5";
 in
 buildGoModule {
   pname = "tailscale";
@@ -39,7 +39,7 @@ buildGoModule {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-/8MJE1Io0MRSUXiFirYDn6FH2qkWQHE7Fl3nJLjieDw=";
+    hash = "sha256-BFitj8A+TfNKTyXBB1YhsEs5NvLUfgJ2IbjB2ipf4xU=";
   };
 
   vendorHash = "sha256-SiUkN6BQK1IQmLfkfPetzvYqRu9ENK6+6txtGxegF5Y=";
