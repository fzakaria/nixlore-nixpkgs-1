From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiosomecomfort: 0.0.30 -> 0.0.32
Date: Fri, 31 Jan 2025 00:44:53 +0000
Message-ID: <378168.patch.76fb0a6e418e@nixpkgs.nixlore.dev>
In-Reply-To: <378168@nixpkgs.nixlore.dev>
References: <378168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378168/commits/76fb0a6e418ed865b7b07cfd6f5b7964704d70e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mkmer/AIOSomecomfort/compare/refs/tags/0.0.30...0.0.32

Changelog: https://github.com/mkmer/AIOSomecomfort/releases/tag/0.0.31
           https://github.com/mkmer/AIOSomecomfort/releases/tag/0.0.32
---
 pkgs/development/python-modules/aiosomecomfort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosomecomfort/default.nix b/pkgs/development/python-modules/aiosomecomfort/default.nix
index 32bb612d8c8b..da49c8107a1d 100644
--- a/pkgs/development/python-modules/aiosomecomfort/default.nix
+++ b/pkgs/development/python-modules/aiosomecomfort/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "aiosomecomfort";
-  version = "0.0.30";
+  version = "0.0.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkmer";
     repo = "AIOSomecomfort";
     tag = version;
-    hash = "sha256-1hKJG1F0tLHVvgaI3m82/11KUmm99zwn26z9G279Cig=";
+    hash = "sha256-5hWnKv5ZOfPvBfDQ/0mUAYbPtjMFd1/RdriQ1APIXXg=";
   };
 
   build-system = [
