From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/packages/python-tree-sitter: fix typo
Date: Thu, 26 Jun 2025 10:52:24 +0000
Message-ID: <420196.patch.cc04c036d79e@nixpkgs.nixlore.dev>
In-Reply-To: <420196@nixpkgs.nixlore.dev>
References: <420196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420196/commits/cc04c036d79ed0d3ab7161725f667449d3f4f928
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/python-tree-sitter.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/packages/python-tree-sitter.section.md b/doc/packages/python-tree-sitter.section.md
index 6ccaa31a6283..cf7375bfd89b 100644
--- a/doc/packages/python-tree-sitter.section.md
+++ b/doc/packages/python-tree-sitter.section.md
@@ -8,7 +8,7 @@ For example, to experiment with the Rust grammar, you can create a shell environ
 
 ```nix
 {
-  pkgs ? <nixpkgs> { },
+  pkgs ? import <nixpkgs> { },
 }:
 
 pkgs.mkShell {
