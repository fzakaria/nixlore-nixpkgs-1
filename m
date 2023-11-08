From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] all-packages.nix: remove whitespaces
Date: Wed, 08 Nov 2023 03:11:53 +0000
Message-ID: <266176.patch.4411614dfde1@nixpkgs.nixlore.dev>
In-Reply-To: <266176@nixpkgs.nixlore.dev>
References: <266176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266176/commits/4411614dfde17dadbeee71ae2db3393a1d87e636
X-GitHub-Login: rwaweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a27c5b833e7..390524ab937c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20066,12 +20066,9 @@ with pkgs;
 
   scons = scons_4_5_2;
   scons_3_1_2 = callPackage ../development/tools/build-managers/scons/3.1.2.nix { };
-
   scons_4_1_0 = callPackage ../development/tools/build-managers/scons/4.1.0.nix { };
-
   scons_4_5_2 = callPackage ../development/tools/build-managers/scons/4.5.2.nix { };
 
-  sconsPackages = dontRecurseIntoAttrs (callPackage ../development/tools/build-managers/scons { });
   mill = callPackage ../development/tools/build-managers/mill { };
 
   sbt = callPackage ../development/tools/build-managers/sbt { };
