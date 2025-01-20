From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.4.0 -> 1.4.1
Date: Mon, 20 Jan 2025 14:17:21 +0000
Message-ID: <375321.patch.0d32e69acecb@nixpkgs.nixlore.dev>
In-Reply-To: <375321@nixpkgs.nixlore.dev>
References: <375321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375321/commits/0d32e69acecbbc71a684ad575b0a24569f57a96b
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dunglas/frankenphp/compare/refs/tags/v1.4.0...v1.4.1

Changelog: https://github.com/dunglas/frankenphp/releases/tag/v1.4.1
---
 pkgs/by-name/fr/frankenphp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index 22ee2678e321..506fdac0ebc5 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -31,13 +31,13 @@ let
 in
 buildGoModule rec {
   pname = "frankenphp";
-  version = "1.4.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "dunglas";
     repo = "frankenphp";
     tag = "v${version}";
-    hash = "sha256-DxKNem7U5DD2l34vIwE6s3TIM1PSixq2J/5jufk1JUc=";
+    hash = "sha256-eXyO+Z/qD15smqb2/S1los/zsBVlxuYq+DAkvksMz/s=";
   };
 
   sourceRoot = "${src.name}/caddy";
