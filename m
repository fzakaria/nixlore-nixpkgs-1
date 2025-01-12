From: "meowking" <mr.meowking@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] aider-chat: 0.70.0 -> 0.71.0
Date: Sun, 12 Jan 2025 11:54:15 +0000
Message-ID: <373160.patch.152d84824001@nixpkgs.nixlore.dev>
In-Reply-To: <373160@nixpkgs.nixlore.dev>
References: <373160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373160/commits/152d848240017492d3e75ddb99d157ea7b56cfe7
X-GitHub-Login: Ziqi-Yang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 8ab78ec533ca..c5feb5ad260e 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.70.0";
+  version = "0.71.0";
   aider-chat = python3.pkgs.buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -22,7 +22,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-wGm6JV9ISRi/p1lA3JyzOdHQKFHFxEhfr+NdShUxm0M=";
+      hash = "sha256-UptGAR0q3JlzYS5QJVeQo/uxBPaivsvOBBjoX869BRU=";
     };
 
     pythonRelaxDeps = true;
