From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peergos: 0.22.0 -> 1.0.0
Date: Wed, 19 Feb 2025 17:39:50 +0000
Message-ID: <383441.patch.8e2cf2338e15@nixpkgs.nixlore.dev>
In-Reply-To: <383441@nixpkgs.nixlore.dev>
References: <383441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383441/commits/8e2cf2338e15c248a03c5416691019eb3ebc4e6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peergos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index bff626692ea9..d853e76e6cac 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation rec {
   pname = "peergos";
-  version = "0.22.0";
+  version = "1.0.0";
   src = fetchurl {
     url = "https://github.com/Peergos/web-ui/releases/download/v${version}/Peergos.jar";
-    hash = "sha256-JjJBHL2wdAt+V9wAujvBIdAw/OAe89sHsYsv+cXEjTY=";
+    hash = "sha256-e0kf9U4nDDf+f+Cv9pHFmtTV9FjIvISRlq2Ox3xODVs=";
   };
 
   dontUnpack = true;
