From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: update reference to docs
Date: Fri, 16 Aug 2024 15:10:47 +0000
Message-ID: <335139.patch.f1cd097be234@nixpkgs.nixlore.dev>
In-Reply-To: <335139@nixpkgs.nixlore.dev>
References: <335139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335139/commits/f1cd097be2344bf6e1602ed304b3df12d96dc9ae
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The XML docs have been migrated to markdown since bfd21cd2c1492b799facdab2e77308c34edbe9e7
---
 lib/types.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index ae482eeef751..8b1d19ff2c61 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -219,7 +219,7 @@ rec {
     else "(${t.description})";
 
   # When adding new types don't forget to document them in
-  # nixos/doc/manual/development/option-types.xml!
+  # nixos/doc/manual/development/option-types.section.md!
   types = rec {
 
     raw = mkOptionType {
