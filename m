From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.pyrainbird: 4.0.2 -> 5.0.0
Date: Sun, 05 May 2024 08:20:11 +0000
Message-ID: <309217.patch.c019fcde7145@nixpkgs.nixlore.dev>
In-Reply-To: <309217@nixpkgs.nixlore.dev>
References: <309217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309217/commits/c019fcde714510cc14d196dda96b411ee84ede85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/pyrainbird/compare/refs/tags/4.0.2...5.0.0

Changelog: https://github.com/allenporter/pyrainbird/releases/tag/5.0.0
---
 pkgs/development/python-modules/pyrainbird/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index 654c73b227b9..a84f8ebe5cec 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -4,9 +4,9 @@
 , fetchFromGitHub
 , freezegun
 , ical
+, mashumaro
 , parameterized
 , pycryptodome
-, pydantic
 , pytest-aiohttp
 , pytest-asyncio
 , pytest-golden
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "pyrainbird";
-  version = "4.0.2";
+  version = "5.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "allenporter";
     repo = "pyrainbird";
     rev = "refs/tags/${version}";
-    hash = "sha256-4AoxLZv0u8wCG3ihw0JqsqsO5zG5UyP4ebSX99ve8sg=";
+    hash = "sha256-72FmcZOCe90Yt/Osa5YALMbdZwxwNgTbpXSmvJdkC8Q=";
   };
 
   postPatch = ''
@@ -47,8 +47,8 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp-retry
     ical
+    mashumaro
     pycryptodome
-    pydantic
     python-dateutil
     pyyaml
     requests
