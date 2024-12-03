From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkov: 3.2.324 -> 3.2.327
Date: Tue, 03 Dec 2024 09:03:34 +0000
Message-ID: <361390.patch.94fd8f102e86@nixpkgs.nixlore.dev>
In-Reply-To: <361390@nixpkgs.nixlore.dev>
References: <361390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361390/commits/94fd8f102e86b6f81b887c75634c704ca8476fd9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.324...3.2.327

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.327
---
 pkgs/development/tools/analysis/checkov/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 56d024279e7c..51c7c85358cd 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.324";
+  version = "3.2.327";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     rev = "refs/tags/${version}";
-    hash = "sha256-ejpPLbPEtqx11CyZ81tG7bH7o5UqbCz9ihOrtApEbDY=";
+    hash = "sha256-a69X8V6bN+cPpHlV+E2CjQTBlqqISy1qBm7K/okHx4M=";
   };
 
   patches = [ ./flake8-compat-5.x.patch ];
