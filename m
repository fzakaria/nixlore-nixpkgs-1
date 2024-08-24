From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.scs: 3.2.4 -> 3.2.7
Date: Sat, 24 Aug 2024 14:57:14 +0000
Message-ID: <337025.patch.74685cd141b5@nixpkgs.nixlore.dev>
In-Reply-To: <337025@nixpkgs.nixlore.dev>
References: <337025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337025/commits/74685cd141b5d6607b93db8d70c425660d5c5499
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bodono/scs-python/compare/refs/tags/3.2.4...3.2.7
---
 pkgs/development/python-modules/scs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 9214204db210..8736930939e3 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "scs";
-  version = "3.2.6";
+  version = "3.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bodono";
     repo = "scs-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-Sl0+1/uEXAg+V2ijDFGmez6hBKQjbi63gN26lPCiEnI=";
+    hash = "sha256-ZhY4h0C8aF3IjD9NMtevcNTSqX+tIUao9bC+WlP+uDk=";
     fetchSubmodules = true;
   };
 
