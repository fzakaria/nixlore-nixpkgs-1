From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docling: 2.28.2 -> 2.28.4
Date: Tue, 08 Apr 2025 20:33:05 +0000
Message-ID: <397208.patch.a1e43425e6df@nixpkgs.nixlore.dev>
In-Reply-To: <397208@nixpkgs.nixlore.dev>
References: <397208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397208/commits/a1e43425e6df9206f17df30a14e7ee7bf85ab60d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling/default.nix b/pkgs/development/python-modules/docling/default.nix
index fddcf855bbbf..d724ff336ef2 100644
--- a/pkgs/development/python-modules/docling/default.nix
+++ b/pkgs/development/python-modules/docling/default.nix
@@ -50,14 +50,14 @@
 
 buildPythonPackage rec {
   pname = "docling";
-  version = "2.28.2";
+  version = "2.28.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling";
     tag = "v${version}";
-    hash = "sha256-YCZhLrukuQ0Y/4h7v6CfD0oMAfcbioqfs5mU9ImtnNM=";
+    hash = "sha256-vc2skcPno6cyRKb3qQ2cfLipxdBicjxUNqII5lRPzKw=";
   };
 
   build-system = [
