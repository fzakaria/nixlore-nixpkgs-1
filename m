From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ppdeep: 20250622 -> 20250625
Date: Thu, 03 Jul 2025 21:32:54 +0000
Message-ID: <422224.patch.9329f9fdc5f0@nixpkgs.nixlore.dev>
In-Reply-To: <422224@nixpkgs.nixlore.dev>
References: <422224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422224/commits/9329f9fdc5f0e402cd0c92b28e9633270e05f5f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ppdeep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ppdeep/default.nix b/pkgs/development/python-modules/ppdeep/default.nix
index c7721b9faa3d..a29e4e2d498c 100644
--- a/pkgs/development/python-modules/ppdeep/default.nix
+++ b/pkgs/development/python-modules/ppdeep/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "ppdeep";
-  version = "20250622";
+  version = "20250625";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QKEcNp8B+K5eE+2DOvfkMMIl9Y+gS3dlGqSWgeQe1Gw=";
+    hash = "sha256-t9pQ5U7ZvXkyY4K28vUfNxgW8ElaUjPe4jqUafh6Kng=";
   };
 
   build-system = [ setuptools ];
