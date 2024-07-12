From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.autarco: 0.3.0 -> 2.0.0
Date: Fri, 12 Jul 2024 14:29:17 +0000
Message-ID: <326568.patch.661df3e41bea@nixpkgs.nixlore.dev>
In-Reply-To: <326568@nixpkgs.nixlore.dev>
References: <326568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326568/commits/661df3e41bea86b3999e834e417c3ae03b8a3227
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klaasnicolaas/python-autarco/compare/refs/tags/v0.3.0...v2.0.0

Changelog: https://github.com/klaasnicolaas/python-autarco/releases/tag/v2.0.0
---
 pkgs/development/python-modules/autarco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autarco/default.nix b/pkgs/development/python-modules/autarco/default.nix
index 72ad0c41fc76..1c98c2fc2cb7 100644
--- a/pkgs/development/python-modules/autarco/default.nix
+++ b/pkgs/development/python-modules/autarco/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "autarco";
-  version = "0.3.0";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "klaasnicolaas";
     repo = "python-autarco";
     rev = "refs/tags/v${version}";
-    hash = "sha256-IBf6Dw2Yf7m+5bQ72K0kPxGdtpl8JowQ9IO3gWS3Vso=";
+    hash = "sha256-e/wi4suDMSQTaSdyYsTiBxVUNvisYBVPqy9Rpk0lwJw=";
   };
 
   pythonRelaxDeps = [ "orjson" ];
