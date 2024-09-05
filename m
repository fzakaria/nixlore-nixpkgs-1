From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python311Packages.llama-index-core: 0.11.3 -> 0.11.6
Date: Thu, 05 Sep 2024 19:57:05 +0000
Message-ID: <339884.patch.c3204ad2d040@nixpkgs.nixlore.dev>
In-Reply-To: <339884@nixpkgs.nixlore.dev>
References: <339884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339884/commits/c3204ad2d0402e5954290dd64a578fffa145cf53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/run-llama/llama_index/compare/refs/tags/v0.11.3...v0.11.6

Changelog: https://github.com/run-llama/llama_index/blob/0.11.6/CHANGELOG.md
---
 pkgs/development/python-modules/llama-index-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index 039ccc9a263c..2667ae62805a 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -47,7 +47,7 @@ in
 
 buildPythonPackage rec {
   pname = "llama-index-core";
-  version = "0.11.3";
+  version = "0.11.6";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     owner = "run-llama";
     repo = "llama_index";
     rev = "refs/tags/v${version}";
-    hash = "sha256-bgkuX7ukN7aEnaUyIbPQ7FoUtsUT9Tq326RQgXNnOpg=";
+    hash = "sha256-UFrUJHy+UJmbZjAdmaTbjOcwB0GUyGOk7TkmsvmLzao=";
   };
 
   sourceRoot = "${src.name}/${pname}";
