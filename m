From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] checkov: 3.2.249 -> 3.2.250
Date: Wed, 11 Sep 2024 09:36:46 +0000
Message-ID: <341165.patch.edf0243cb755@nixpkgs.nixlore.dev>
In-Reply-To: <341165@nixpkgs.nixlore.dev>
References: <341165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341165/commits/edf0243cb755bef75fdc717f84507ba0848cb66c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.249...3.2.250

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.250
---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 366f18f50266..40efe28bcc3e 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.249";
+  version = "3.2.250";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     rev = "refs/tags/${version}";
-    hash = "sha256-xsb57uCPLzrqMA2T0rcbnmXlsioagFr0yc4wcRUubPI=";
+    hash = "sha256-/GFZR4fpio5oTBacrEiS8M2BIOsdmr4Uz9m/k6edjYI=";
   };
 
   patches = [ ./flake8-compat-5.x.patch ];
