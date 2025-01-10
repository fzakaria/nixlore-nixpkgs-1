From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.python-homewizard-energy: 7.0.1 -> 8.0.0
Date: Fri, 10 Jan 2025 08:16:51 +0000
Message-ID: <372593.patch.da38623f1238@nixpkgs.nixlore.dev>
In-Reply-To: <372593@nixpkgs.nixlore.dev>
References: <372593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372593/commits/da38623f12385f43b46fac7be6fc6132d97f0e60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DCSBL/python-homewizard-energy/compare/refs/tags/v7.0.1...v8.0.0

Changelog: https://github.com/homewizard/python-homewizard-energy/releases/tag/v8.0.0
---
 .../python-modules/python-homewizard-energy/default.nix   | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-homewizard-energy/default.nix b/pkgs/development/python-modules/python-homewizard-energy/default.nix
index 147f0e33373c..8e8539949331 100644
--- a/pkgs/development/python-modules/python-homewizard-energy/default.nix
+++ b/pkgs/development/python-modules/python-homewizard-energy/default.nix
@@ -6,7 +6,9 @@
   backoff,
   buildPythonPackage,
   fetchFromGitHub,
+  mashumaro,
   multidict,
+  orjson,
   poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
@@ -17,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "python-homewizard-energy";
-  version = "7.0.1";
+  version = "8.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +28,7 @@ buildPythonPackage rec {
     owner = "DCSBL";
     repo = "python-homewizard-energy";
     tag = "v${version}";
-    hash = "sha256-ugTdqo3XIqOtjPVj8X5shoy+/z7VKk2H0kFHJVZxkUQ=";
+    hash = "sha256-E4BJny6vTisNkd+Zqfax9GO8Vn0hjG/yt32kRStBe/k=";
   };
 
   postPatch = ''
@@ -40,7 +42,9 @@ buildPythonPackage rec {
     aiohttp
     async-timeout
     backoff
+    mashumaro
     multidict
+    orjson
   ];
 
   __darwinAllowLocalNetworking = true;
