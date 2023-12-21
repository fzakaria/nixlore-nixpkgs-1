From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercure: 0.15.6 -> 0.15.7
Date: Thu, 21 Dec 2023 08:14:47 +0000
Message-ID: <275787.patch.aa116be80fcc@nixpkgs.nixlore.dev>
In-Reply-To: <275787@nixpkgs.nixlore.dev>
References: <275787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275787/commits/aa116be80fccde8a87e6b53eed793568ea0efe09
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dunglas/mercure/compare/v0.15.6...v0.15.7

Changelog: https://github.com/dunglas/mercure/releases/tag/v0.15.7
---
 pkgs/by-name/me/mercure/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mercure/package.nix b/pkgs/by-name/me/mercure/package.nix
index 06b674d6a5bb..5a3adbe559e3 100644
--- a/pkgs/by-name/me/mercure/package.nix
+++ b/pkgs/by-name/me/mercure/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule rec {
   pname = "mercure";
-  version = "0.15.6";
+  version = "0.15.7";
 
   src = fetchFromGitHub {
     owner = "dunglas";
     repo = "mercure";
     rev = "v${version}";
-    hash = "sha256-sGMjb7Ilm+RqR6bRGLAYB/nciE5oHeitDllr4H11uHU=";
+    hash = "sha256-3ar8LoIBwxBovyL9TUCHV13A9IvGp77wt7tNFvE3eEs=";
   };
 
   sourceRoot = "source/caddy";
 
-  vendorHash = "sha256-v0YKlkflo7eKXh38uqsnxZlLr3+fFl8EMeUsf8UMU48=";
+  vendorHash = "sha256-pN0FnRy1d+iDpFImCQMWRzs6uG8qgAYY1AREMrCsNfQ=";
 
   subPackages = [ "mercure" ];
   excludedPackages = [ "../cmd/mercure" ];
