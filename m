From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Format: lib/path.nix
Date: Wed, 12 Feb 2025 07:43:23 +0000
Message-ID: <381381.patch.ef85e0daa092@nixpkgs.nixlore.dev>
In-Reply-To: <381381@nixpkgs.nixlore.dev>
References: <381381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381381/commits/ef85e0daa092c9eae0d32c7ce16b889728a5fbc0
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/path/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/lib/path/default.nix b/lib/path/default.nix
index 62c5b7d3c5da..4ffee65e1cf5 100644
--- a/lib/path/default.nix
+++ b/lib/path/default.nix
@@ -178,7 +178,6 @@ in
 
           append p s == append p (subpath.normalise s)
 
-
     # Inputs
 
     `path`
@@ -249,7 +248,6 @@ in
 
     - `hasPrefix` is a [non-strict partial order](https://en.wikipedia.org/wiki/Partially_ordered_set#Non-strict_partial_order) over the set of all path values.
 
-
     # Inputs
 
     `path1`
@@ -309,7 +307,6 @@ in
 
           removePrefix p (append p s) == subpath.normalise s
 
-
     # Inputs
 
     `path1`
@@ -383,7 +380,6 @@ in
 
           dirOf (splitRoot p).root == (splitRoot p).root
 
-
     # Inputs
 
     `path`
@@ -443,7 +439,6 @@ in
     which occur when Nix files in the store use relative path expressions.
     :::
 
-
     # Inputs
 
     `path`
@@ -517,7 +512,6 @@ in
 
     - The string doesn't contain any `..` path components.
 
-
     # Inputs
 
     `value`
@@ -598,7 +592,6 @@ in
 
           ps != [] -> subpath.join ps == subpath.normalise (concatStringsSep "/" ps)
 
-
     # Inputs
 
     `subpaths`
@@ -671,7 +664,6 @@ in
 
           subpath.join (subpath.components s) == subpath.normalise s
 
-
     # Inputs
 
     `subpath`
@@ -742,7 +734,6 @@ in
 
           builtins.tryEval (subpath.normalise p)).success == subpath.isValid p
 
-
     # Inputs
 
     `subpath`
