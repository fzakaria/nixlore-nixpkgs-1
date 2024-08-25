From: "Nathan Scully" <nathan.r.scully@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] pnpm: 9.1.1 -> 9.3.0
Date: Sun, 25 Aug 2024 21:34:59 +0000
Message-ID: <337344.patch.1f011f99a6d6@nixpkgs.nixlore.dev>
In-Reply-To: <337344@nixpkgs.nixlore.dev>
References: <337344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337344/commits/1f011f99a6d61de0d17c725808666f90df310445
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ff6c421c69b7fe3eb6d7dd86756781fe415e230)
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 6fe9bc5cbe4f..d6a47cfebf4b 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -8,8 +8,8 @@ let
       hash = "sha256-aR/hdu6pqKgN8g5JdvPftEoEhBzriFY4/iomF0+B5l4=";
     };
     "9" = {
-      version = "9.1.1";
-      hash = "sha256-lVHoA9y3oYOf31QWFTqEQGDHvOATIYzoI0EFMlBKwQs=";
+      version = "9.3.0";
+      hash = "sha256-4fno0aFmB6Rt08FYtfen3HlFUB0cYiLUVNY9Az0dkY8=";
     };
   };
 
