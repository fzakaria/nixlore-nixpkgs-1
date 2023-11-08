From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.fileset: Remove unused bindings
Date: Wed, 08 Nov 2023 23:05:47 +0000
Message-ID: <266349.patch.9cbd394aa036@nixpkgs.nixlore.dev>
In-Reply-To: <266349@nixpkgs.nixlore.dev>
References: <266349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266349/commits/9cbd394aa036442e0ccd0459908b96a5a60b2a9e
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks nixd!
---
 lib/fileset/internal.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
index 853115df9f61..d55c84a395e7 100644
--- a/lib/fileset/internal.nix
+++ b/lib/fileset/internal.nix
@@ -7,7 +7,6 @@ let
     isString
     pathExists
     readDir
-    seq
     split
     trace
     typeOf
@@ -17,7 +16,6 @@ let
     attrNames
     attrValues
     mapAttrs
-    setAttrByPath
     zipAttrsWith
     ;
 
@@ -28,7 +26,6 @@ let
   inherit (lib.lists)
     all
     commonPrefix
-    drop
     elemAt
     filter
     findFirst
