From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0.0.10-alpha -> 0.0.14-alpha
Date: Thu, 27 Feb 2025 12:28:38 +0000
Message-ID: <385540.patch.7b4e24ebef1c@nixpkgs.nixlore.dev>
In-Reply-To: <385540@nixpkgs.nixlore.dev>
References: <385540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385540/commits/7b4e24ebef1c38244d01d1c3f7a774cdf6f85da2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exo-explore/exo/compare/refs/tags/v0.0.10-alpha...0.0.14-alpha

Changelog: https://github.com/exo-explore/exo/releases/tag/v0.0.14-alpha
---
 pkgs/by-name/ex/exo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 9931d0fa15ee..919815c9ec61 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exo";
-  version = "0.0.10-alpha";
+  version = "0.0.14-alpha";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-JJGjr9RLiJ23mPpSsx6exs8hXx/ZkL5rl8i6Xg1vFhY=";
+    hash = "sha256-GoYfpr6oFpreWQtSomOwgfzSoBAbjqGZ1mcc0u9TBl4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -42,10 +42,10 @@ python3Packages.buildPythonApplication rec {
     requests
     rich
     scapy
-    tenacity
     tqdm
     transformers
     tinygrad
+    uvloop
   ];
 
   pythonImportsCheck = [
