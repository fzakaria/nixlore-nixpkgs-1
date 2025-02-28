From: "cor" <cor@pruijs.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aider-chat: 0.74.1 -> 0.75.1
Date: Fri, 28 Feb 2025 13:08:06 +0000
Message-ID: <385795.patch.0c6721eeb751@nixpkgs.nixlore.dev>
In-Reply-To: <385795@nixpkgs.nixlore.dev>
References: <385795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385795/commits/0c6721eeb751a42a88d4c383af15d213a6e88eee
X-GitHub-Login: cor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 518bc74638ac..ad95824015d0 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.74.1";
+  version = "0.75.1";
   aider-chat = python3.pkgs.buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -22,7 +22,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-JXzkvuSOOEUxNqF6l5USzIPftpnIW+CptEv/0yp0eGM=";
+      hash = "sha256-TQDYrkSW58E1/lIBuJsgpXst8OAbaTyNX1SM8mdFgzU";
     };
 
     pythonRelaxDeps = true;
@@ -100,6 +100,7 @@ let
       smmap
       sniffio
       sounddevice
+      socksio
       soundfile
       soupsieve
       tiktoken
