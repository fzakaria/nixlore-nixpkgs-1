From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shelfmark: 1.7.2 -> 1.8.0
Date: Fri, 11 Dec 2026 18:21:28 +0000
Message-ID: <600943.patch.38b32f1d7dd6@nixpkgs.nixlore.dev>
In-Reply-To: <600943@nixpkgs.nixlore.dev>
References: <600943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600943/commits/38b32f1d7dd665ef9b8a5966ab6bacc7ec24edb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211182128.q8hhYpYKTi_zFeSX9tM0XOxi5jYb5O-sxn0GtRzeGzw@z>

---
 pkgs/by-name/sh/shelfmark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index 7170169b4a16..7a74e8e8daf5 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -41,13 +41,13 @@ let
     publicsuffixlist
   ];
 
-  version = "1.7.2";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "calibrain";
     repo = "shelfmark";
     tag = "v${version}";
-    hash = "sha256-EEClImnY9xW4qOzfCLCFgrp9gbxdMGWOQzXolkxVa+I=";
+    hash = "sha256-4rgWaW1XKYvFw/UGEZEmFHUbr4Pcin/G2i4hdCLBplU=";
   };
 
   frontend = buildNpmPackage (finalAttrs: {
@@ -56,7 +56,7 @@ let
 
     sourceRoot = "${finalAttrs.src.name}/src/frontend";
 
-    npmDepsHash = "sha256-uVbsjh0lKPzYD+2OWv6+FYFkgBqmN5OgdLGu87+qc7Q=";
+    npmDepsHash = "sha256-ngaPaEANDi9gRKkadGkgwWkAhJMN537RD5XhXQkRl48=";
 
     installPhase = ''
       runHook preInstall
