From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp: 1.84.2 -> 1.85
Date: Sun, 02 Mar 2025 15:51:08 +0000
Message-ID: <386407.patch.60e221e43fe3@nixpkgs.nixlore.dev>
In-Reply-To: <386407@nixpkgs.nixlore.dev>
References: <386407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386407/commits/60e221e43fe3ce2e03bd9d24166753c660fff6f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LostRuins/koboldcpp/releases/tag/v1.85
Diff: https://github.com/LostRuins/koboldcpp/compare/v1.84.2...v1.85
(cherry picked from commit f5acc15ac138cf67a3d411181f5c8c1f4c8c5777)
---
 pkgs/by-name/ko/koboldcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 3efb8caf7fd4..0ef217e236f5 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -41,13 +41,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.84.2";
+  version = "1.85";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7x6p6xI88WmBu+7It5Q54vJyy9Jtejh6Dk6CjpCv5Xo=";
+    hash = "sha256-ahmZmCnIjbFDVkAX0JtEJerhb9qzEhh+X/dxrB72HjI=";
   };
 
   enableParallelBuilding = true;
