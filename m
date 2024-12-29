From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] koboldcpp: 1.80.3 -> 1.81
Date: Sun, 29 Dec 2024 11:55:39 +0000
Message-ID: <369092.patch.b706ecc0190b@nixpkgs.nixlore.dev>
In-Reply-To: <369092@nixpkgs.nixlore.dev>
References: <369092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369092/commits/b706ecc0190b5a9dde55882532200673b68f73a6
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LostRuins/koboldcpp/releases/tag/v1.81
Diff: https://github.com/LostRuins/koboldcpp/compare/v1.80.3...v1.81
(cherry picked from commit 55b977f4832ba7354ab66060f4c6e9f07d9be3a2)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 6ecb7295e018..97244f532733 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -41,13 +41,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.80.3";
+  version = "1.81";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-uxqn4t2dDaVSkVilJOflNbG2Q3fH3Yid8qdEaDGfIcw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VRT/8rlLI3J/w8hPJ+g7UYSczbRwemz6R8bO+HLAiMM=";
   };
 
   enableParallelBuilding = true;
