From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.elevenlabs: 1.54.0 -> 1.55.0
Date: Fri, 28 Mar 2025 17:39:28 +0000
Message-ID: <394062.patch.77c1bce73c27@nixpkgs.nixlore.dev>
In-Reply-To: <394062@nixpkgs.nixlore.dev>
References: <394062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394062/commits/77c1bce73c2745ca2681eec07713a4cf0d741462
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elevenlabs/elevenlabs-python/compare/refs/tags/v1.54.0...v1.55.0

Changelog: https://github.com/elevenlabs/elevenlabs-python/releases/tag/v1.55.0
---
 pkgs/development/python-modules/elevenlabs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elevenlabs/default.nix b/pkgs/development/python-modules/elevenlabs/default.nix
index bcdc676ac753..4dfe1dcc5741 100644
--- a/pkgs/development/python-modules/elevenlabs/default.nix
+++ b/pkgs/development/python-modules/elevenlabs/default.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "1.54.0";
+  version = "1.55.0";
   tag = "v${version}";
 in
 buildPythonPackage {
@@ -24,7 +24,7 @@ buildPythonPackage {
     owner = "elevenlabs";
     repo = "elevenlabs-python";
     inherit tag;
-    hash = "sha256-IW0iXzkoh4a7NzhG4VqU7z2rtUEUi6JEEDxHNkMjMBA=";
+    hash = "sha256-gcEffuhnwpxOMcKXZ54H1LJEnmTdFgN2ISzPRzxNh9Q=";
   };
 
   build-system = [ poetry-core ];
