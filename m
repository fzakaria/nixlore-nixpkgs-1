From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.graphrag: 0.9.0 -> 1.0.0
Date: Tue, 17 Dec 2024 09:32:28 +0000
Message-ID: <365845.patch.d9930314d267@nixpkgs.nixlore.dev>
In-Reply-To: <365845@nixpkgs.nixlore.dev>
References: <365845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365845/commits/d9930314d2674f176451669736cef87f43e2d371
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/graphrag/compare/refs/tags/v0.9.0...v1.0.0

Changelog: https://github.com/microsoft/graphrag/blob/v1.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/graphrag/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/graphrag/default.nix b/pkgs/development/python-modules/graphrag/default.nix
index 32d75be5178d..6c312725aad5 100644
--- a/pkgs/development/python-modules/graphrag/default.nix
+++ b/pkgs/development/python-modules/graphrag/default.nix
@@ -40,14 +40,14 @@
 
 buildPythonPackage rec {
   pname = "graphrag";
-  version = "0.9.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "graphrag";
     rev = "refs/tags/v${version}";
-    hash = "sha256-LD7cfea8uyCYVMhsHXQBHho7jiwEmlqYrrfZs/7oeyc=";
+    hash = "sha256-037PBiIyxcdJSut9kF4L23wNEJBdKM/M2I/0f4iVayo=";
   };
 
   build-system = [
