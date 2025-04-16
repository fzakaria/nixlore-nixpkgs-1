From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.kubernetes-asyncio: 31.1.0 -> 32.3.0
Date: Wed, 16 Apr 2025 22:41:58 +0000
Message-ID: <399330.patch.4062e1076423@nixpkgs.nixlore.dev>
In-Reply-To: <399330@nixpkgs.nixlore.dev>
References: <399330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399330/commits/4062e10764233e229ca45eeda994e91b78a448af
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tomplus/kubernetes_asyncio/compare/refs/tags/31.1.0...refs/tags/32.3.0

Changelog: https://github.com/tomplus/kubernetes_asyncio/blob/refs/tags/32.3.0/CHANGELOG.md
---
 .../development/python-modules/kubernetes-asyncio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kubernetes-asyncio/default.nix b/pkgs/development/python-modules/kubernetes-asyncio/default.nix
index 308d7dd8bb7b..456ce3e9b6cd 100644
--- a/pkgs/development/python-modules/kubernetes-asyncio/default.nix
+++ b/pkgs/development/python-modules/kubernetes-asyncio/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "kubernetes-asyncio";
-  version = "31.1.0";
+  version = "32.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomplus";
     repo = "kubernetes_asyncio";
     tag = version;
-    hash = "sha256-YKBqhUeLqLiQ6bK235zTm4salnSLUxl4DUiFLQSjWqw=";
+    hash = "sha256-EqFecu389zS/DqwoMz9ptaLv+jwJhABTEdMv8nwCSTQ=";
   };
 
   postPatch = ''
