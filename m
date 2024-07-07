From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] categories: add `assembler`
Date: Sun, 07 Jul 2024 21:30:27 +0000
Message-ID: <325357.patch.9cfb472251bd@nixpkgs.nixlore.dev>
In-Reply-To: <325357@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357/commits/9cfb472251bdc39beb32f248097265316f0cc3a7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/categories.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/categories.nix b/lib/categories.nix
index ff0eda924a09..b2ad125eaa95 100644
--- a/lib/categories.nix
+++ b/lib/categories.nix
@@ -917,6 +917,16 @@ let
       '';
       relatedCategories = [ /* Always empty*/ ];
     };
+    assembler = {
+      name = "Assembler";
+      description = ''
+        A program that converts files written in assembly language to binary
+        code.
+      '';
+      relatedCategories = [
+        allCategories.compiler
+      ];
+    };
     compiler = {
       name = "Compiler";
       description = ''
