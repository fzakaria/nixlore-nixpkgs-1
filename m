From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.types.attrTag: Update optionMeta comment
Date: Wed, 11 Sep 2024 14:01:53 +0000
Message-ID: <341199.patch.67ab16abb578@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199/commits/67ab16abb578a86b137b7d6dba03a09e6f8313fc
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index e730ec44ad2a..8893f73e8cf9 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -685,7 +685,7 @@ rec {
             then
               { ${choice} =
                   (lib.modules.evalOptionValue'
-                    { }  # Can't have option meta attributes in attrTag for now; needs `merge` function interface upgrade
+                    { }  # Would need something like `attrTagWith { optionMeta = { }; }`, and a good way to retrieve the `meta`s
                     (loc ++ [choice])
                     tags.${choice}
                     checkedValueDefs
