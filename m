From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add missing word
Date: Tue, 05 Mar 2024 13:51:41 +0000
Message-ID: <293509.patch.3c22bb9942ca@nixpkgs.nixlore.dev>
In-Reply-To: <293509@nixpkgs.nixlore.dev>
References: <293509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293509/commits/3c22bb9942ca5c83b8f616a9b2670a532f2b7203
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Sidhion <DanielSidhion@users.noreply.github.com>
---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 6bd4f01f05d7..ebac469fcd4f 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -706,7 +706,7 @@ rec {
     ```
   */
   mapAttrsRecursive =
-    # A function, given an attribute path as a list of strings and the corresponding attribute value, returns a new value.
+    # A function that, given an attribute path as a list of strings and the corresponding attribute value, returns a new value.
     f:
     # Attribute set to recursively map over.
     set:
