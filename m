From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] categories: add `compiler`
Date: Sun, 07 Jul 2024 21:30:26 +0000
Message-ID: <325357.patch.fef21de5ef4d@nixpkgs.nixlore.dev>
In-Reply-To: <325357@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357/commits/fef21de5ef4dbac8c3fb73cc8f9b846c7a07bdf6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/categories.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/categories.nix b/lib/categories.nix
index 3942ef5f5097..ff0eda924a09 100644
--- a/lib/categories.nix
+++ b/lib/categories.nix
@@ -917,6 +917,16 @@ let
       '';
       relatedCategories = [ /* Always empty*/ ];
     };
+    compiler = {
+      name = "Compiler";
+      description = ''
+        A program that converts a source from a language to another, usually
+        from a higher, human-readable level to a lower, machine level.
+     '';
+      relatedCategories = [
+        allCategories.development
+      ];
+    };
   };
 
   allCategories = lib.foldl lib.recursiveUpdate {} [
