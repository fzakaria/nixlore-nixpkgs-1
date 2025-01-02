From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.4.0-unstable-2024-12-23 -> 0.5.0-unstable-2025-01-02
Date: Thu, 02 Jan 2025 19:18:49 +0000
Message-ID: <370337.patch.e9c3525392f9@nixpkgs.nixlore.dev>
In-Reply-To: <370337@nixpkgs.nixlore.dev>
References: <370337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370337/commits/e9c3525392f9e2b7257d79900bf1d4ab3396fdd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index de4c17532b39..2c68bb6a4504 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -37,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.4.0-unstable-2024-12-23";
+  version = "0.5.0-unstable-2025-01-02";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "c2e9c877dd82e9bf79c8ede7bc8cffb591a31c76";
-    hash = "sha256-6LmNLH5Fy+9AYDXLh/YFThs3EUgA6gnmUEvBltkUQig=";
+    rev = "77d217244142c11e01a960da4558ae122e20b3a8";
+    hash = "sha256-LN/K+sX0ZxznxYysQvVG2+tOBURbzQ+scZLDwT6zBLE=";
     fetchSubmodules = true;
   };
 
