From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hawkeye: fix typo
Date: Tue, 15 Apr 2025 11:39:29 +0000
Message-ID: <398841.patch.23983bb57194@nixpkgs.nixlore.dev>
In-Reply-To: <398841@nixpkgs.nixlore.dev>
References: <398841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398841/commits/23983bb57194d57663655e9a733d54e51b4ee1c1
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix typo in meta homepage
---
 pkgs/by-name/ha/hawkeye/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hawkeye/package.nix b/pkgs/by-name/ha/hawkeye/package.nix
index 87c36b489103..f363131d7b47 100644
--- a/pkgs/by-name/ha/hawkeye/package.nix
+++ b/pkgs/by-name/ha/hawkeye/package.nix
@@ -24,7 +24,7 @@ rustPackages.rustPlatform.buildRustPackage rec {
   ];
 
   meta = {
-    homepage = "https://github.com/korandoro/hawkeye";
+    homepage = "https://github.com/korandoru/hawkeye";
     description = "Simple license header checker and formatter, in multiple distribution forms";
     license = lib.licenses.asl20;
     mainProgram = "hawkeye";
