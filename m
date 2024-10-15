From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.open-clip-torch: 2.26.1 -> 2.27.0
Date: Tue, 15 Oct 2024 21:55:45 +0000
Message-ID: <348896.patch.05d8994d75f1@nixpkgs.nixlore.dev>
In-Reply-To: <348896@nixpkgs.nixlore.dev>
References: <348896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348896/commits/05d8994d75f134bf66ad7fe94a2e9a8b35c16b20
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mlfoundations/open_clip/compare/refs/tags/v2.26.1...v2.27.0

Changelog: https://github.com/mlfoundations/open_clip/releases/tag/v2.27.0
---
 pkgs/development/python-modules/open-clip-torch/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
index a315c3d0d070..2dbd6db3e0b6 100644
--- a/pkgs/development/python-modules/open-clip-torch/default.nix
+++ b/pkgs/development/python-modules/open-clip-torch/default.nix
@@ -11,6 +11,7 @@
   huggingface-hub,
   protobuf,
   regex,
+  safetensors,
   sentencepiece,
   timm,
   torch,
@@ -28,14 +29,14 @@
 }:
 buildPythonPackage rec {
   pname = "open-clip-torch";
-  version = "2.26.1";
+  version = "2.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlfoundations";
     repo = "open_clip";
     rev = "refs/tags/v${version}";
-    hash = "sha256-XjPOsGet8VNzwEwzz14f1nF3XOgpkb4OERIc6VrDDZ8=";
+    hash = "sha256-1LdxgRl72fDYdM9tZKMnHTvAY5QsWYiQSDWEGrngaOo=";
   };
 
   build-system = [ pdm-backend ];
@@ -45,6 +46,7 @@ buildPythonPackage rec {
     huggingface-hub
     protobuf
     regex
+    safetensors
     sentencepiece
     timm
     torch
