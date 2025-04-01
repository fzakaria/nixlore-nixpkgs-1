From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.execnb: 0.1.11 -> 0.1.12
Date: Tue, 01 Apr 2025 12:02:05 +0000
Message-ID: <395156.patch.0cb548d6f6cc@nixpkgs.nixlore.dev>
In-Reply-To: <395156@nixpkgs.nixlore.dev>
References: <395156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395156/commits/0cb548d6f6ccc33cece41c92eb6d56f1f1135161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fastai/execnb/releases/tag/0.1.12

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/execnb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
index 9633920074ac..6c6ed5b6b2ed 100644
--- a/pkgs/development/python-modules/execnb/default.nix
+++ b/pkgs/development/python-modules/execnb/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "execnb";
-  version = "0.1.11";
+  version = "0.1.12";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-67N2iK21Q0MAwlhnxpRLfKDFsAPLf1/az4nrff5M+Og=";
+    hash = "sha256-ZZMoB4AI2un09nNVWKp9zkcJRMHH1lSYjcMp6d0p+d8=";
   };
 
   build-system = [ setuptools ];
