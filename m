From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] all-packages.nix: remove whitespaces
Date: Sat, 28 Oct 2023 23:22:32 +0000
Message-ID: <264058.patch.e1797a53314c@nixpkgs.nixlore.dev>
In-Reply-To: <264058@nixpkgs.nixlore.dev>
References: <264058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264058/commits/e1797a53314c2d87a64f76cd2244b274ac81494f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f14d5fddb567..e2a893221a0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20049,12 +20049,9 @@ with pkgs;
 
   scons = scons_4_5_2;
   scons_3_1_2 = callPackage ../development/tools/build-managers/scons/3.1.2.nix { };
-
   scons_4_1_0 = callPackage ../development/tools/build-managers/scons/4.1.0.nix { };
-
   scons_4_5_2 = callPackage ../development/tools/build-managers/scons/4.5.2.nix { };
 
-  sconsPackages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons { });
   mill = callPackage ../development/tools/build-managers/mill { };
 
   sbt = callPackage ../development/tools/build-managers/sbt { };
