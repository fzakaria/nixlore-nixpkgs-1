From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.anthropic: 0.52.2 -> 0.55.0
Date: Sat, 14 Jun 2025 18:27:28 +0000
Message-ID: <416751.patch.c398bc61d424@nixpkgs.nixlore.dev>
In-Reply-To: <416751@nixpkgs.nixlore.dev>
References: <416751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416751/commits/c398bc61d424ad33648b920f22be76f047675579
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anthropic/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index de7f25e359e7..64e2337a54c6 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -24,20 +24,21 @@
   dirty-equals,
   nest-asyncio,
   pytest-asyncio,
+  pytest-xdist,
   pytestCheckHook,
   respx,
 }:
 
 buildPythonPackage rec {
   pname = "anthropic";
-  version = "0.52.2";
+  version = "0.55.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anthropics";
     repo = "anthropic-sdk-python";
     tag = "v${version}";
-    hash = "sha256-vCIS2NDsScKESfYFHDTSRLb9ZhUsrEPHyfuubrbc+44=";
+    hash = "sha256-2IdsWNQdp4Cr6xP1MDnj5EN/jyGcxuc5bTKg349DpI8=";
   };
 
   postPatch = ''
@@ -69,6 +70,7 @@ buildPythonPackage rec {
     dirty-equals
     nest-asyncio
     pytest-asyncio
+    pytest-xdist
     pytestCheckHook
     respx
   ];
