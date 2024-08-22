From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: 0.50.0 -> 0.51.0
Date: Thu, 22 Aug 2024 20:46:14 +0000
Message-ID: <336619.patch.2907ec251c10@nixpkgs.nixlore.dev>
In-Reply-To: <336619@nixpkgs.nixlore.dev>
References: <336619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336619/commits/2907ec251c1098e0960f40462b32313dd1ab5ae3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index 087d1a056c0a..c36578975241 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.50.0";
+  version = "0.51.0";
 in
 python3.pkgs.buildPythonApplication {
   pname = "aider-chat";
@@ -22,8 +22,8 @@ python3.pkgs.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "paul-gauthier";
     repo = "aider";
-    rev = "v${version}";
-    hash = "sha256-hRUxzljtgLGEDwHf6UtQzGQM8CgiRtgNLlVoKa2jU3o=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vomRXWL3++1R8jpjMKbsGrB+B1FWQxVbLKxuPttnspw=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
