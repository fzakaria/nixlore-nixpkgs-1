From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp: 1.78 -> 1.79.1
Date: Thu, 05 Dec 2024 03:01:40 +0000
Message-ID: <361948.patch.64aa5f6925bf@nixpkgs.nixlore.dev>
In-Reply-To: <361948@nixpkgs.nixlore.dev>
References: <361948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361948/commits/64aa5f6925bf118724f5863bdf5fc626b4514646
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LostRuins/koboldcpp/releases/tag/v1.79.1
Diff: https://github.com/LostRuins/koboldcpp/compare/v1.78...v1.79.1
(cherry picked from commit bf9afe0e85aacce5336c14fb56d3bcba24ccfcde)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 4d328bc24401..22feecc0b003 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -53,13 +53,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.78";
+  version = "1.79.1";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-6RvodNWO/IVGlKxC/zt0itYDzymhk+hEBpbmQ1jHigU=";
+    hash = "sha256-RHeEI6mJklGF7BQXxLwxSr1xD6GsI9+fio888UxKru0=";
   };
 
   enableParallelBuilding = true;
