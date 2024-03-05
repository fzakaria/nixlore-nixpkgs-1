From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add missing word
Date: Tue, 05 Mar 2024 13:51:40 +0000
Message-ID: <293509.patch.cfd9a9e6afd0@nixpkgs.nixlore.dev>
In-Reply-To: <293509@nixpkgs.nixlore.dev>
References: <293509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293509/commits/cfd9a9e6afd0f74cc55c62252ec6b55771ce55c5
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Sidhion <DanielSidhion@users.noreply.github.com>
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 9054ce57e461..6bd4f01f05d7 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -739,7 +739,7 @@ rec {
   mapAttrsRecursiveCond =
     # A function that, given the attribute set the recursion is currently at, determines if to recurse deeper into that attribute set.
     cond:
-    # A function, given an attribute path as a list of strings and the corresponding attribute value, returns a new value.
+    # A function that, given an attribute path as a list of strings and the corresponding attribute value, returns a new value.
     # The attribute value is either an attribute set for which `cond` returns false, or something other than an attribute set.
     f:
     # Attribute set to recursively map over.
