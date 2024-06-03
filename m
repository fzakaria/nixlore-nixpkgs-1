From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Apply suggestions from code review
Date: Mon, 03 Jun 2024 10:02:16 +0000
Message-ID: <316862.patch.2b222754b912@nixpkgs.nixlore.dev>
In-Reply-To: <316862@nixpkgs.nixlore.dev>
References: <316862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316862/commits/2b222754b912142713de78f2027b2416200f4006
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @infinisil

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 lib/options.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 437e1c4b8517..eba3f54fb602 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -78,8 +78,6 @@ rec {
   /**
     Creates an Option attribute set. mkOption accepts an attribute set with the following keys:
 
-    All keys default to `null` when not given.
-
     # Inputs
 
     Structured attribute set
@@ -88,7 +86,6 @@ rec {
       `default`
       : Optional default value used when no definition is given in the configuration.
 
-
       `defaultText`
       : Substitute for documenting the `default`, if evaluating the default value during documentation rendering is not possible.
       : Can be any nix value that evaluates.
@@ -101,7 +98,7 @@ rec {
       : Usage with `lib.literalMD` or `lib.literalExpression` is supported
 
       `description`
-      : Optional string describing the option.
+      : Optional string describing the option. This is required if option documentation is generated.
 
       `relatedPackages`
       : Optional related packages used in the manual (see `genRelatedPackages` in `../nixos/lib/make-options-doc/default.nix`).
