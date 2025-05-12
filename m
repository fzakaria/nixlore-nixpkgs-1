From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.elevenlabs: 1.57.0 -> 1.58.1
Date: Mon, 12 May 2025 19:55:21 +0000
Message-ID: <406556.patch.7a7efabd4bd7@nixpkgs.nixlore.dev>
In-Reply-To: <406556@nixpkgs.nixlore.dev>
References: <406556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406556/commits/7a7efabd4bd7016609b89425d27b6799fa454709
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elevenlabs/elevenlabs-python/compare/refs/tags/v1.57.0...refs/tags/v1.58.1

Changelog: https://github.com/elevenlabs/elevenlabs-python/releases/tag/v1.58.0
           https://github.com/elevenlabs/elevenlabs-python/releases/tag/v1.58.1
---
 pkgs/development/python-modules/elevenlabs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index 0d1820ed3f53..d737d6a02d0e 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "1.57.0";
+  version = "1.58.1";
   tag = "v${version}";
 in
 buildPythonPackage {
@@ -24,7 +24,7 @@ buildPythonPackage {
     owner = "elevenlabs";
     repo = "elevenlabs-python";
     inherit tag;
-    hash = "sha256-t5/el7rmJvZHBCfmRhJ61ZJenELH99GEJ6XNRkpcKNo=";
+    hash = "sha256-zg+vIJaTH7ev8YiPLVqM+8J352afPQVyeq+1UDwOUac=";
   };
 
   build-system = [ poetry-core ];
