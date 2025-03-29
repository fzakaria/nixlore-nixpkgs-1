From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msrtool: 24.12 -> 25.03
Date: Sat, 29 Mar 2025 12:47:39 +0000
Message-ID: <394309.patch.f70643416f2b@nixpkgs.nixlore.dev>
In-Reply-To: <394309@nixpkgs.nixlore.dev>
References: <394309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394309/commits/f70643416f2b7e0bf0c2c1d7cea22772bcadab8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 7f2777b3a5d4..e0892eda4b57 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  version = "24.12";
+  version = "25.03";
 
   commonMeta = {
     description = "Various coreboot-related tools";
@@ -45,7 +45,7 @@ let
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = version;
-          hash = "sha256-PtHvzMf9sKvrgWVT5XVCy4BbMklCKcpnJAE+WeE2Cgs=";
+          hash = "sha256-tsNdsH+GxjLUTd7KXHMZUTNTIAWeKJ3BNy1Lehjo8Eo=";
         };
 
         enableParallelBuilding = true;
