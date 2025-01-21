From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0.0.5-alpha -> 0.0.9-alpha
Date: Tue, 21 Jan 2025 07:30:42 +0000
Message-ID: <375446.patch.c0175f9f84d3@nixpkgs.nixlore.dev>
In-Reply-To: <375446@nixpkgs.nixlore.dev>
References: <375446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375446/commits/c0175f9f84d3961161828796534d9922eaa1d510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/exo-explore/exo/compare/refs/tags/v0.0.5-alpha...0.0.9-alpha

Changelog: https://github.com/exo-explore/exo/releases/tag/v0.0.9-alpha
---
 pkgs/by-name/ex/exo/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 03cc972dca1d..ea5877437013 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -7,14 +7,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "exo";
-  version = "0.0.5-alpha";
+  version = "0.0.9-alpha";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
     tag = "v${version}";
-    hash = "sha256-bAbKmLoJbDVwGoWTxA3a0CUzVFoso6/Uz6e48MSJDgw=";
+    hash = "sha256-H3Jxq0GS3Ha9cDsIHCsTupD0/Mp80Mxf2NvAyZytTb0=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -30,7 +30,6 @@ python3Packages.buildPythonApplication rec {
     grpcio
     grpcio-tools
     jinja2
-    netifaces
     numpy
     nuitka
     nvidia-ml-py
@@ -42,6 +41,7 @@ python3Packages.buildPythonApplication rec {
     pydantic
     requests
     rich
+    scapy
     tenacity
     tqdm
     transformers
@@ -74,6 +74,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "Run your own AI cluster at home with everyday devices";
     homepage = "https://github.com/exo-explore/exo";
+    changelog = "https://github.com/exo-explore/exo/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "exo";
