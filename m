From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkov: 3.2.402 -> 3.2.403
Date: Fri, 11 Apr 2025 09:36:17 +0000
Message-ID: <397899.patch.6e0875c3ab1b@nixpkgs.nixlore.dev>
In-Reply-To: <397899@nixpkgs.nixlore.dev>
References: <397899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397899/commits/6e0875c3ab1bccc0e85292c13a46d4d11a5f880d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.402...3.2.403

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.403
---
 pkgs/by-name/ch/checkov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index a4a062696551..fdbaf2a10981 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.402";
+  version = "3.2.403";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     tag = version;
-    hash = "sha256-1HeRhFZ6do6Iy+RfhtHRq4u941fEP3VRMovYvM3LqxU=";
+    hash = "sha256-/gcDSlxPaRvqtRGmdr4xOa782cP58a7THCRatXGRYQ8=";
   };
 
   pythonRelaxDeps = [
