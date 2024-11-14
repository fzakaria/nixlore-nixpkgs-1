From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] checkov: 3.2.293 -> 3.2.296
Date: Thu, 14 Nov 2024 08:38:14 +0000
Message-ID: <355854.patch.c0693a4ec559@nixpkgs.nixlore.dev>
In-Reply-To: <355854@nixpkgs.nixlore.dev>
References: <355854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355854/commits/c0693a4ec55911530d00d888b3f93f2b71e72598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.293...3.2.296

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.296
---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 595a1bfebdf1..ae948958e355 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.293";
+  version = "3.2.296";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     rev = "refs/tags/${version}";
-    hash = "sha256-XPzLhBSolaxWggaw2PDBZ23pnQ7E2scK5bjp+O17fiA=";
+    hash = "sha256-lHfAbgi5Ut3vwkEqIEXrvBFhEn1exIEB1PZmbVnqKbU=";
   };
 
   patches = [ ./flake8-compat-5.x.patch ];
