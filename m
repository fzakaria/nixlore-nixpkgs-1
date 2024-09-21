From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python312Packages.grpc-google-iam-v1: 0.13.0 -> 0.13.1
Date: Sat, 21 Sep 2024 04:28:42 +0000
Message-ID: <343421.patch.a28eb1184656@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421/commits/a28eb11846566990e895acd574a266ffbf7ec4c7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build with latest protobuf
---
 .../development/python-modules/grpc-google-iam-v1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpc-google-iam-v1/default.nix b/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
index 17ede6dee378..0f0062f4a344 100644
--- a/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
+++ b/pkgs/development/python-modules/grpc-google-iam-v1/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "grpc-google-iam-v1";
-  version = "0.13.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-grpc-google-iam-v1";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pmwHDzOaXrgqXZiaxIn01CtiAG+XRBGr8BgzbG/F1uw=";
+    hash = "sha256-FLDx2zbM0qqLa+k/7xexyv5/YHlSOdikrbU2eYbxDM0=";
   };
 
   nativeBuildInputs = [ setuptools ];
