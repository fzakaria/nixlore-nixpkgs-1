From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkov: 3.2.395 -> 3.2.396
Date: Wed, 02 Apr 2025 06:57:26 +0000
Message-ID: <395397.patch.234cdf862b06@nixpkgs.nixlore.dev>
In-Reply-To: <395397@nixpkgs.nixlore.dev>
References: <395397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395397/commits/234cdf862b0628e891def086f5999e3f2fb23cb8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.395...3.2.396

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.396
---
 pkgs/by-name/ch/checkov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index 38837d434bc3..1bdf939e5318 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.395";
+  version = "3.2.396";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     tag = version;
-    hash = "sha256-rwaDksQtxB9A0vWVty28qlE/HlyivWmnRp77K94vJzs=";
+    hash = "sha256-Ppj8dxxT+BcqrxJRycFBBb0QmoFI1yY0/eE7bZY2QaQ=";
   };
 
   pythonRelaxDeps = [
