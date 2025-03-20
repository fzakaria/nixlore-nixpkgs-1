From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] lib/modules: fix typo
Date: Thu, 20 Mar 2025 11:42:48 +0000
Message-ID: <391544.patch.4f802d935ca4@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544/commits/4f802d935ca444a51ae83d45baa42c2a27a9c683
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index bb16acac7e24..13844feb303f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1167,7 +1167,7 @@ let
       if isDefined then
         if type.merge ? v2 then
           # check and merge share the same closure
-          # .headError is either non-present null or an error describing string
+          # .headError is either not-present, null, or a string describing the error
           if checkedAndMerged.headError or null != null then
             throw "A definition for option `${showOption loc}' is not of type `${type.description}'. TypeError: ${checkedAndMerged.headError.message}"
           else
