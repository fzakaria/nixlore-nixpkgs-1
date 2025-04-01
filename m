From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkov: 3.2.393 -> 3.2.395
Date: Tue, 01 Apr 2025 07:31:44 +0000
Message-ID: <395100.patch.b4092fd5a199@nixpkgs.nixlore.dev>
In-Reply-To: <395100@nixpkgs.nixlore.dev>
References: <395100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395100/commits/b4092fd5a19909d9b4af84e20a4b47867257eb93
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bridgecrewio/checkov/compare/refs/tags/3.2.393...3.2.395

Changelog: https://github.com/bridgecrewio/checkov/releases/tag/3.2.395
---
 pkgs/by-name/ch/checkov/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index 6dc888d7f7fb..38837d434bc3 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 python3.pkgs.buildPythonApplication rec {
   pname = "checkov";
-  version = "3.2.393";
+  version = "3.2.395";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bridgecrewio";
     repo = "checkov";
     tag = version;
-    hash = "sha256-0yq5jBUXfQUeE+9SlzT9v2j0ldBpA9qWulYRsvzXuR8=";
+    hash = "sha256-rwaDksQtxB9A0vWVty28qlE/HlyivWmnRp77K94vJzs=";
   };
 
   pythonRelaxDeps = [
