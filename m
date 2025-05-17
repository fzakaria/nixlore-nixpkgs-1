From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] checkov: 3.2.416 -> 3.2.422
Date: Sat, 17 May 2025 13:32:12 +0000
Message-ID: <407958.patch.3cd2b481f0ba@nixpkgs.nixlore.dev>
In-Reply-To: <407958@nixpkgs.nixlore.dev>
References: <407958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407958/commits/3cd2b481f0ba53682ee162bb8f24af9220092908
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.416...refs/tags/3.2.422

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.422
---
 pkgs/by-name/ch/checkov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index 2a1f79a8f48f..f5246507a610 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.416";
+  version = "3.2.422";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     tag = version;
-    hash = "sha256-exxU3w1dcd+tBHvdjJvjtevs7b01Pog47Of+u5dnWTo=";
+    hash = "sha256-betJZ9RpbknB5cTp+42VPiQ3rht6LVNetjUMFkdCWi4=";
   };
 
   pythonRelaxDeps = [
