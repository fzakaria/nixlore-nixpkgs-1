From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] nixos/docs: fixup freeform modules docs
Date: Wed, 14 Aug 2024 17:55:33 +0000
Message-ID: <334680.patch.598fdec54962@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/598fdec549622fe478c97beeba5e3f0dadcb999c
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/freeform-modules.section.md | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
index 12c2b393a40f..86a1ad89f195 100644
--- a/nixos/doc/manual/development/freeform-modules.section.md
+++ b/nixos/doc/manual/development/freeform-modules.section.md
@@ -29,7 +29,8 @@ Most freeform submodules can also be represented as freeform records.
 The following example is equivalent to the first submodule example:
 
 ```nix
-{ lib, config, ... }: {
+{ lib, config, ... }:
+{
 
   options.settings = lib.mkOption {
     type = lib.types.record {
@@ -44,12 +45,12 @@ The following example is equivalent to the first submodule example:
           # We could also set `optional = true` instead of setting a default:
           # optional = true;
         };
+      };
     };
   };
 }
 ```
 
-::: {#ex-freeform-module .example}
 ### Freeform submodule
 
 The following shows a submodule assigning a freeform type that allows
