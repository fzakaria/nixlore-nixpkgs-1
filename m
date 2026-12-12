From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.26.0 -> 0.26.1
Date: Sat, 12 Dec 2026 06:56:45 +0000
Message-ID: <601182.patch.bf1e6ea1de29@nixpkgs.nixlore.dev>
In-Reply-To: <601182@nixpkgs.nixlore.dev>
References: <601182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601182/commits/bf1e6ea1de29db6e6a68a7a124a8a6eef5b3fa15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FreeTubeApp/FreeTube/releases/tag/v0.26.1-beta
Diff: https://github.com/FreeTubeApp/FreeTube/compare/v0.26.0-beta...v0.26.1-beta
(cherry picked from commit 083e58a4484b87266624e578192a7315f3bf4565)
---
 pkgs/by-name/fr/freetube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index 203d12acae24..b1ee8efd52db 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.26.0";
+  version = "0.26.1";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
     repo = "FreeTube";
     tag = "v${finalAttrs.version}-beta";
-    hash = "sha256-RaDpx24z3x+PfPBbPMs8ob37e+FqE6JSvDGbT827S8Q=";
+    hash = "sha256-usQGw3BSiAhzUpFgew+bo50K2s4bSCJk0CvwLXnae20=";
   };
 
   __structuredAttrs = true;
