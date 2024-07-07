From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] create base category `software`
Date: Sun, 07 Jul 2024 21:30:24 +0000
Message-ID: <325357.patch.b472a7c45de7@nixpkgs.nixlore.dev>
In-Reply-To: <325357@nixpkgs.nixlore.dev>
References: <325357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325357/commits/b472a7c45de706f7e95fee2155462d45ff85fdc4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/categories.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/lib/categories.nix b/lib/categories.nix
index b21edc36fa39..7ae015f60886 100644
--- a/lib/categories.nix
+++ b/lib/categories.nix
@@ -46,6 +46,18 @@ let
 
   # "Custom" list of categories for the use of Nixpkgs
   nixpkgsAdditionalCategories = {
+    software = {
+      name = "Software";
+      description = ''
+        Any piece of software, here understood as a set of data, routines and
+        programs associated with the operation of a computer system.
+
+        This category is a catch-all placeholder for situations in which a more
+        specific category is not possible or desired - such as automatically
+        generated packages.
+      '';
+      relatedCategories = [ /* Always empty*/ ];
+    };
   };
 
   allCategories = lib.foldl lib.recursiveUpdate {} [
