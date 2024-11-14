From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] checkov: 3.2.291 -> 3.2.293
Date: Thu, 14 Nov 2024 08:38:13 +0000
Message-ID: <355854.patch.4554bacfe756@nixpkgs.nixlore.dev>
In-Reply-To: <355854@nixpkgs.nixlore.dev>
References: <355854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355854/commits/4554bacfe7561a3f9cf91075cea7fd79e7fbf63f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.291...3.2.293

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.293
---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index c0cea09646f5..595a1bfebdf1 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.291";
+  version = "3.2.293";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     rev = "refs/tags/${version}";
-    hash = "sha256-CpLJD76FK2kX4p8M41S/GmGAwfTX1ugyyl10MEG4WNY=";
+    hash = "sha256-XPzLhBSolaxWggaw2PDBZ23pnQ7E2scK5bjp+O17fiA=";
   };
 
   patches = [ ./flake8-compat-5.x.patch ];
