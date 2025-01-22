From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildPython*: remove redundant parenthesis
Date: Wed, 22 Jan 2025 20:28:59 +0000
Message-ID: <375921.patch.6d2625c64b87@nixpkgs.nixlore.dev>
In-Reply-To: <375921@nixpkgs.nixlore.dev>
References: <375921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375921/commits/6d2625c64b872b468f632a46a5e27173bca35602
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is intentionally unformatted
for smoother merging and rebasing experience.
---
 .../interpreters/python/mk-python-derivation.nix            | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 3f919a095df7..698cb402e46d 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -207,8 +207,7 @@ in
 
 let
   # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
-  self = (
-    stdenv.mkDerivation (
+  self = stdenv.mkDerivation (
       finalAttrs:
       let
   format' =
@@ -450,8 +449,7 @@ let
           unittestFlagsArray = attrs.unittestFlagsArray;
         }
       )
-    )
-  );
+    );
 
   # This derivation transformation function must be independent to `attrs`
   # for fixed-point arguments support in the future.
