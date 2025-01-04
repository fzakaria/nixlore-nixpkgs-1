From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] shadps4: 0.4.0-unstable-2024-12-08 -> 0.4.0-unstable-2024-12-23
Date: Sat, 04 Jan 2025 17:47:09 +0000
Message-ID: <370922.patch.60363a69f3e9@nixpkgs.nixlore.dev>
In-Reply-To: <370922@nixpkgs.nixlore.dev>
References: <370922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370922/commits/60363a69f3e93944208c66caadbaae9e0cf19896
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1aa29a6462e19b1b24b902de306cb5b82d3deacf)
---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index ef64555a8e60..382599fc23b7 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.4.0-unstable-2024-12-08";
+  version = "0.4.0-unstable-2024-12-23";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "4fb2247196d4626bab8f2c28710b0c34cad053fe";
-    hash = "sha256-bRURBUhIVQLrBxJFaJirw3n1n7xviRoAZGLZ+rV/UeM=";
+    rev = "c2e9c877dd82e9bf79c8ede7bc8cffb591a31c76";
+    hash = "sha256-6LmNLH5Fy+9AYDXLh/YFThs3EUgA6gnmUEvBltkUQig=";
     fetchSubmodules = true;
   };
 
