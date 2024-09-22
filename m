From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: 0.56.0 -> 0.57.0
Date: Sun, 22 Sep 2024 16:32:46 +0000
Message-ID: <343759.patch.38a2fd5a023a@nixpkgs.nixlore.dev>
In-Reply-To: <343759@nixpkgs.nixlore.dev>
References: <343759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343759/commits/38a2fd5a023ab0e003101d46ce5aa17275f2fc37
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index dcbbf36e8c2f..d1ed4c6f936b 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.56.0";
+  version = "0.57.0";
 in
 python3.pkgs.buildPythonApplication {
   pname = "aider-chat";
@@ -23,7 +23,7 @@ python3.pkgs.buildPythonApplication {
     owner = "paul-gauthier";
     repo = "aider";
     rev = "refs/tags/v${version}";
-    hash = "sha256-e0Fqj67vYt41Zbr1FN2fuLp6cHRius8RtacBHLgB9dM=";
+    hash = "sha256-ErDepSju8B4GochHKxL03aUfOLAiNfTaXBAllAZ144M=";
   };
 
   pythonRelaxDeps = true;
@@ -60,6 +60,7 @@ python3.pkgs.buildPythonApplication {
       pypandoc
       pyperclip
       pyyaml
+      psutil
       rich
       scipy
       sounddevice
