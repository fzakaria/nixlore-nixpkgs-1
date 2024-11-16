From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.docling-ibm-models: fix build
Date: Sat, 16 Nov 2024 20:54:06 +0000
Message-ID: <356561.patch.47b9bcc74411@nixpkgs.nixlore.dev>
In-Reply-To: <356561@nixpkgs.nixlore.dev>
References: <356561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356561/commits/47b9bcc74411e3cd8da5a73f2a9a9bfacb7329b2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-ibm-models/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/docling-ibm-models/default.nix b/pkgs/development/python-modules/docling-ibm-models/default.nix
index dbd7b4e819ec..166bc362b6fa 100644
--- a/pkgs/development/python-modules/docling-ibm-models/default.nix
+++ b/pkgs/development/python-modules/docling-ibm-models/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "lxml"
     "mean_average_precision"
+    "pillow"
     "torchvision"
   ];
 
