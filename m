From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 2.8.4 -> 2.9.0
Date: Tue, 31 Dec 2024 20:23:23 +0000
Message-ID: <369771.patch.606c016fcd84@nixpkgs.nixlore.dev>
In-Reply-To: <369771@nixpkgs.nixlore.dev>
References: <369771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369771/commits/606c016fcd8443a9e977b9f9e3d15de3e8231ffb
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/caddyserver/caddy/compare/v2.8.4...v2.9.0
---
 pkgs/by-name/ca/caddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 337fda2c0d2e..66d374595524 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -9,7 +9,7 @@
 , stdenv
 }:
 let
-  version = "2.8.4";
+  version = "2.9.0";
   dist = fetchFromGitHub {
     owner = "caddyserver";
     repo = "dist";
@@ -25,10 +25,10 @@ buildGoModule {
     owner = "caddyserver";
     repo = "caddy";
     rev = "v${version}";
-    hash = "sha256-CBfyqtWp3gYsYwaIxbfXO3AYaBiM7LutLC7uZgYXfkQ=";
+    hash = "sha256-ea1Cch0LOGVGO9CVvS61EHVwJule4HZRizpQYP1QA2w=";
   };
 
-  vendorHash = "sha256-1Api8bBZJ1/oYk4ZGIiwWCSraLzK9L+hsKXkFtk6iVM=";
+  vendorHash = "sha256-HEQCNOv4vO5QsbmoT0acRoaJ4sB0dzF1zcR38778nBI=";
 
   subPackages = [ "cmd/caddy" ];
 
