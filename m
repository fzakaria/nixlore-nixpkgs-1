From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] checkov: 3.2.400 -> 3.2.402
Date: Fri, 11 Apr 2025 09:36:16 +0000
Message-ID: <397899.patch.9abe29cdb25e@nixpkgs.nixlore.dev>
In-Reply-To: <397899@nixpkgs.nixlore.dev>
References: <397899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397899/commits/9abe29cdb25e7b25a9157f0db4f30bb7759af1c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.400...3.2.402

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.402
---
 pkgs/by-name/ch/checkov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index eca5647ce705..a4a062696551 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.400";
+  version = "3.2.402";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     tag = version;
-    hash = "sha256-R0u1O0az4LMrE7m3PVyLmNf1ru90ym5lbpWAd3T+0QU=";
+    hash = "sha256-1HeRhFZ6do6Iy+RfhtHRq4u941fEP3VRMovYvM3LqxU=";
   };
 
   pythonRelaxDeps = [
