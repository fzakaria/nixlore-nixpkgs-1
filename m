From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkov: 3.2.342 -> 3.2.343
Date: Fri, 20 Dec 2024 07:12:13 +0000
Message-ID: <366735.patch.7190b523e2be@nixpkgs.nixlore.dev>
In-Reply-To: <366735@nixpkgs.nixlore.dev>
References: <366735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366735/commits/7190b523e2bef39dc2b041375ca6176dc7803715
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.342...3.2.343

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.343
---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index de190f76127e..f309fb1e10af 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.342";
+  version = "3.2.343";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     rev = "refs/tags/${version}";
-    hash = "sha256-/Cl+n4ctOTGnF/wMZ2a2yBaYpeYhh03I5LO1WGGnqYc=";
+    hash = "sha256-PTwJlkj4gDZQPF12C2vP0uYZ0RYymfHIWHaWcJsDKW8=";
   };
 
   patches = [ ./flake8-compat-5.x.patch ];
