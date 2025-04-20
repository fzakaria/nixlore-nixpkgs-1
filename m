From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] textlsp: unpin tree-sitter
Date: Sun, 20 Apr 2025 14:38:53 +0000
Message-ID: <400343.patch.1a45115282d8@nixpkgs.nixlore.dev>
In-Reply-To: <400343@nixpkgs.nixlore.dev>
References: <400343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400343/commits/1a45115282d81cb40d0be03e9124dac8965fb183
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textlsp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/textlsp/package.nix b/pkgs/by-name/te/textlsp/package.nix
index 24abaca86ef8..2b6ad6f59bf8 100644
--- a/pkgs/by-name/te/textlsp/package.nix
+++ b/pkgs/by-name/te/textlsp/package.nix
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonApplication rec {
     pygls
     lsprotocol
     language-tool-python
-    tree-sitter_0_21
+    tree-sitter
     gitpython
     appdirs
     openai
