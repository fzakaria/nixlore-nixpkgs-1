From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] all-packages.nix: remove whitespaces
Date: Sat, 28 Oct 2023 23:22:23 +0000
Message-ID: <264057.patch.0049dabb5268@nixpkgs.nixlore.dev>
In-Reply-To: <264057@nixpkgs.nixlore.dev>
References: <264057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264057/commits/0049dabb5268ea0392274f2aea20d5c3ff91705e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cc8000bdbd8..cb78545c76fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20052,12 +20052,9 @@ with pkgs;
 
   scons = scons_4_5_2;
   scons_3_1_2 = callPackage ../development/tools/build-managers/scons/3.1.2.nix { };
-
   scons_4_1_0 = callPackage ../development/tools/build-managers/scons/4.1.0.nix { };
-
   scons_4_5_2 = callPackage ../development/tools/build-managers/scons/4.5.2.nix { };
 
-  sconsPackages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons { });
   mill = callPackage ../development/tools/build-managers/mill { };
 
   sbt = callPackage ../development/tools/build-managers/sbt { };
