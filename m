From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 2.9.0 -> 2.9.1
Date: Wed, 08 Jan 2025 15:41:37 +0000
Message-ID: <372172.patch.fbb6c94269f4@nixpkgs.nixlore.dev>
In-Reply-To: <372172@nixpkgs.nixlore.dev>
References: <372172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372172/commits/fbb6c94269f4393a560a03ad77a74ddf5fcc7748
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/caddyserver/caddy/compare/refs/tags/v2.9.0...v2.9.1
---
 pkgs/by-name/ca/caddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 760ec1d8e7ae..e0c83377c670 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -10,7 +10,7 @@
   stdenv,
 }:
 let
-  version = "2.9.0";
+  version = "2.9.1";
   dist = fetchFromGitHub {
     owner = "caddyserver";
     repo = "dist";
@@ -26,10 +26,10 @@ buildGoModule {
     owner = "caddyserver";
     repo = "caddy";
     tag = "v${version}";
-    hash = "sha256-ea1Cch0LOGVGO9CVvS61EHVwJule4HZRizpQYP1QA2w=";
+    hash = "sha256-XW1cBW7mk/aO/3IPQK29s4a6ArSKjo7/64koJuzp07I=";
   };
 
-  vendorHash = "sha256-HEQCNOv4vO5QsbmoT0acRoaJ4sB0dzF1zcR38778nBI=";
+  vendorHash = "sha256-qrlpuqTnFn/9oMTMovswpS1eAI7P9gvesoMpsIWKcY8=";
 
   subPackages = [ "cmd/caddy" ];
 
