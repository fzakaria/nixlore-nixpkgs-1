From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Format file
Date: Wed, 04 Sep 2024 14:42:50 +0000
Message-ID: <339556.patch.e929f2c97bfb@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556/commits/e929f2c97bfbd4169d1b50884fd4b5bc73e70e8a
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwntools/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 86249802e90e..6eb634620ad7 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -72,8 +72,7 @@ let
     ++ lib.optionals withS390 [ pkgsCross.s390.buildPackages.binutils-unwrapped ]
     ++ lib.optionals withSparc [ pkgsCross.sparc.buildPackages.binutils-unwrapped ]
     ++ lib.optionals withSparc64 [ pkgsCross.sparc64.buildPackages.binutils-unwrapped ]
-    ++ lib.optionals withVax [ pkgsCross.vax.buildPackages.binutils-unwrapped ]
-    ;
+    ++ lib.optionals withVax [ pkgsCross.vax.buildPackages.binutils-unwrapped ];
 
   binutilsPath = lib.makeBinPath binutilsList;
 in
