From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.openai: 1.13.3 -> 1.14.2
Date: Tue, 19 Mar 2024 19:00:58 +0000
Message-ID: <297248.patch.63811d974956@nixpkgs.nixlore.dev>
In-Reply-To: <297248@nixpkgs.nixlore.dev>
References: <297248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297248/commits/63811d974956a357fa87b8f1504452340fa07d36
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openai/openai-python/compare/refs/tags/v1.13.3...v1.14.2

Changelog: https://github.com/openai/openai-python/releases/tag/v1.14.2
---
 pkgs/development/python-modules/openai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 45d9c90e5d77..019040e54109 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.13.3";
+  version = "1.14.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7.1";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-8SHXUrPLZ7lgvB0jqZlcvKq5Zv2d2UqXjJpgiBpR8P8=";
+    hash = "sha256-vCqumS4OlG6kJSLMMXBKkh9eBAnemQXjeYc2qy2gLRo=";
   };
 
   nativeBuildInputs = [
