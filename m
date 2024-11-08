From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gguf: add missing dep, unbreak
Date: Fri, 08 Nov 2024 12:29:29 +0000
Message-ID: <354467.patch.9ef4d05b491d@nixpkgs.nixlore.dev>
In-Reply-To: <354467@nixpkgs.nixlore.dev>
References: <354467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354467/commits/9ef4d05b491d709c56172ede6d18d388b09e6ac9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gguf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gguf/default.nix b/pkgs/development/python-modules/gguf/default.nix
index 4040dbd16ac7..c3cb68d64fc0 100644
--- a/pkgs/development/python-modules/gguf/default.nix
+++ b/pkgs/development/python-modules/gguf/default.nix
@@ -6,6 +6,7 @@
   poetry-core,
   pythonOlder,
   tqdm,
+  pyyaml,
 }:
 buildPythonPackage rec {
   pname = "gguf";
@@ -23,6 +24,7 @@ buildPythonPackage rec {
     numpy
     poetry-core
     tqdm
+    pyyaml
   ];
 
   meta = with lib; {
