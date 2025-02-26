From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.memprof: 3.0.2 -> 3.1.0
Date: Wed, 26 Feb 2025 06:56:07 +0000
Message-ID: <385182.patch.88d1fc206b2a@nixpkgs.nixlore.dev>
In-Reply-To: <385182@nixpkgs.nixlore.dev>
References: <385182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385182/commits/88d1fc206b2a43c28d1793222016ec235bfb03fd
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arnaud-lb/php-memory-profiler/compare/3.0.2...3.1.0

Changelog: https://github.com/arnaud-lb/php-memory-profiler/releases/tag/3.1.0
---
 pkgs/development/php-packages/memprof/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/memprof/default.nix b/pkgs/development/php-packages/memprof/default.nix
index f5839e9663e9..2b6b3de25fdf 100644
--- a/pkgs/development/php-packages/memprof/default.nix
+++ b/pkgs/development/php-packages/memprof/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "3.0.2";
+  version = "3.1.0";
 in
 buildPecl {
   inherit version;
@@ -16,7 +16,7 @@ buildPecl {
     owner = "arnaud-lb";
     repo = "php-memory-profiler";
     rev = version;
-    hash = "sha256-K8YcvCobErBkaWFTkVGLXXguQPOLIgQuRGWJF+HAIRA=";
+    hash = "sha256-gq+txAU2Fw+Zm1aIu0lwPUHRqtccNcHFpp0fm3f7BnQ=";
   };
 
   configureFlags = [ "--with-judy-dir=${judy}" ];
