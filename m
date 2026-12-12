From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: 3.101.0 -> 3.104.0
Date: Sat, 12 Dec 2026 00:17:55 +0000
Message-ID: <601096.patch.d66c6621a7fe@nixpkgs.nixlore.dev>
In-Reply-To: <601096@nixpkgs.nixlore.dev>
References: <601096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601096/commits/d66c6621a7fe94c78e8fd504187b709d0540e8b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 26fe9667a813..3183387979c1 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.101.0";
+  version = "3.104.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-r+nPg7DnSpvbjYKZC66q8oSeuJlAQXwldsOlu/1WmF8=";
+    hash = "sha256-te2CMp8ttvE4FKxYiQQcVkpFNzxhIE9I8rC8GTEIUBM=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-7E2Tyqts2lIASqO2FcnJLUpQZqCb7Ywx3oO2mmwhgbI=";
+  npmDepsHash = "sha256-KWbXkYJXYoTRkqRmVnWRssWJv1iD33ShrdMf86mgg7A=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
