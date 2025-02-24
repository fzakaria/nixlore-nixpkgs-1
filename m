From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiowebostv: 0.6.2 -> 0.7.0
Date: Mon, 24 Feb 2025 23:20:27 +0000
Message-ID: <384898.patch.67c1a3a412bd@nixpkgs.nixlore.dev>
In-Reply-To: <384898@nixpkgs.nixlore.dev>
References: <384898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384898/commits/67c1a3a412bd00fc68d5d2b9de3dd3aab05af574
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aiowebostv/compare/refs/tags/v0.6.2...v0.7.0

Changelog: https://github.com/home-assistant-libs/aiowebostv/releases/tag/v0.7.0
---
 pkgs/development/python-modules/aiowebostv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowebostv/default.nix b/pkgs/development/python-modules/aiowebostv/default.nix
index 5720666d7865..c8449370e11e 100644
--- a/pkgs/development/python-modules/aiowebostv/default.nix
+++ b/pkgs/development/python-modules/aiowebostv/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "aiowebostv";
-  version = "0.6.2";
+  version = "0.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "aiowebostv";
     tag = "v${version}";
-    hash = "sha256-H5ZhG69F5w1fZBepxqWGo29XnK3Tn6dgota64k2GJbw=";
+    hash = "sha256-tEdAIuUqf3z9Vy9M8dpJvxHaL5Q7veHBL0hTdLdoZzM=";
   };
 
   build-system = [ setuptools ];
