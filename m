From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadps4: 0.6.0-unstable-2025-03-18 -> 0.7.0-unstable-2025-03-30
Date: Sun, 30 Mar 2025 11:23:06 +0000
Message-ID: <394582.patch.7f433c6353f3@nixpkgs.nixlore.dev>
In-Reply-To: <394582@nixpkgs.nixlore.dev>
References: <394582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394582/commits/7f433c6353f39146e1f7ea57154dcdae45d03bf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadps4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
index ff35f290a91d..d44805267338 100644
--- a/pkgs/by-name/sh/shadps4/package.nix
+++ b/pkgs/by-name/sh/shadps4/package.nix
@@ -38,13 +38,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shadps4";
-  version = "0.6.0-unstable-2025-03-18";
+  version = "0.7.0-unstable-2025-03-30";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadPS4";
-    rev = "171f755c139764d83e6fc712fcbbcc9d4c5c5956";
-    hash = "sha256-vYOI4ffKN8QPg6om3T0PUu2I/K84Y7Hn2iUfVHi7N7o=";
+    rev = "3f33d218b35fcf7af7ca445c80a1f711eb77e474";
+    hash = "sha256-2sUI9+71GnrELcH4Pe0ZpNLjVYcejnJHaGCEbN8k2+I=";
     fetchSubmodules = true;
   };
 
