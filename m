From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: (erratum) remove AndersonTorres from maintainers
Date: Wed, 12 Feb 2025 10:37:15 +0000
Message-ID: <381425.patch.9d3b73191933@nixpkgs.nixlore.dev>
In-Reply-To: <381425@nixpkgs.nixlore.dev>
References: <381425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381425/commits/9d3b731919337f5bd0cc51a611ab533e6b89798c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index 8e9097c95bf0..0a56e72ae815 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -144,9 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open and full-featured framework for image processing";
     mainProgram = "gmic";
     license = lib.licenses.cecill21;
-    maintainers = [
-      lib.maintainers.
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
