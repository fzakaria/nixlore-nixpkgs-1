From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deezer-python: 7.1.0 -> 7.1.1
Date: Wed, 25 Dec 2024 22:07:20 +0000
Message-ID: <368214.patch.f3a4952aa90e@nixpkgs.nixlore.dev>
In-Reply-To: <368214@nixpkgs.nixlore.dev>
References: <368214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368214/commits/f3a4952aa90e6697c371f2d24b2f0eb5d3880ef9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/browniebroke/deezer-python/compare/refs/tags/v7.1.0...v7.1.1

Changelog: https://github.com/browniebroke/deezer-python/releases/tag/v7.1.1
---
 pkgs/development/python-modules/deezer-python/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
index 78d31ec97224..e022c30623de 100644
--- a/pkgs/development/python-modules/deezer-python/default.nix
+++ b/pkgs/development/python-modules/deezer-python/default.nix
@@ -4,7 +4,7 @@
   environs,
   fetchFromGitHub,
   httpx,
-  poetry-core,
+  setuptools,
   pytest-cov-stub,
   pytest-mock,
   pytest-vcr,
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "deezer-python";
-  version = "7.1.0";
+  version = "7.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -24,10 +24,10 @@ buildPythonPackage rec {
     owner = "browniebroke";
     repo = "deezer-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-d+cN6f6jw8D+noxyYl/TpDAkeTb8Krt+r0/Ai65cvdU=";
+    hash = "sha256-3TYgOa8NWGhkVIT5HkDdpHGyj7FzP8n02a36KHW6IC4=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ setuptools ];
 
   dependencies = [ httpx ];
 
