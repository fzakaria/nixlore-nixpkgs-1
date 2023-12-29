From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nginxModules.echo: 0.62 -> 0.63
Date: Fri, 29 Dec 2023 02:50:07 +0000
Message-ID: <277450.patch.f462bea34eb7@nixpkgs.nixlore.dev>
In-Reply-To: <277450@nixpkgs.nixlore.dev>
References: <277450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277450/commits/f462bea34eb7b82f7c4a21e66bb62264fd51304c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openresty/echo-nginx-module/compare/v0.62...v0.63
---
 pkgs/servers/http/nginx/modules.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index a635ef92b25c..e08365162b2c 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -233,14 +233,14 @@ let self = {
 
   echo = rec {
     name = "echo";
-    version = "0.62";
+    version = "0.63";
 
     src = fetchFromGitHub {
       name = "echo";
       owner = "openresty";
       repo = "echo-nginx-module";
       rev = "v${version}";
-      sha256 = "0kr1y094yw1a9fyrf4w73ikq18w5ys463wza9n7yfl77xdwirnvl";
+      hash = "sha256-K7oOE0yxPYLf+3YMVbBsncpHRpGHXjs/8B5QPO3MQC4=";
     };
 
     meta = with lib; {
