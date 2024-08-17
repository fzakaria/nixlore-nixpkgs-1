From: "Kazuki Okamoto" <kazuki.okamoto@kakkun61.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] just fix markup
Date: Sat, 17 Aug 2024 07:50:46 +0000
Message-ID: <335311.patch.55eedcc6dce5@nixpkgs.nixlore.dev>
In-Reply-To: <335311@nixpkgs.nixlore.dev>
References: <335311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335311/commits/55eedcc6dce5980712887fb456abab57b6738407
X-GitHub-Login: kakkun61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 0e0d79120296..bcdc94f3c4c3 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -455,7 +455,7 @@ rec {
 
       1. Takes a function `p`, or a path to a Nix file that contains a function `p`, which takes an attribute set and returns value of arbitrary type `a`,
       2. Takes an attribute set `args` with explicit attributes to pass to `p`,
-      3. Calls `f` with attributes from the original attribute set `attrs` passed to `newScope` updated with `args, i.e. `attrs // args`, if they match the attributes in the argument of `p`.
+      3. Calls `f` with attributes from the original attribute set `attrs` passed to `newScope` updated with `args`, i.e. `attrs // args`, if they match the attributes in the argument of `p`.
 
       All such functions `p` will be called with the same value for `attrs`.
 
