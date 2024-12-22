From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbfstool: 24.08 -> 24.12
Date: Sun, 22 Dec 2024 01:15:12 +0000
Message-ID: <367256.patch.07bb1cfc29d9@nixpkgs.nixlore.dev>
In-Reply-To: <367256@nixpkgs.nixlore.dev>
References: <367256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367256/commits/07bb1cfc29d91b8fa2a4e02d1155108545ba2e4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 82c0acd63f12..7f2777b3a5d4 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  version = "24.08";
+  version = "24.12";
 
   commonMeta = {
     description = "Various coreboot-related tools";
@@ -45,7 +45,7 @@ let
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = version;
-          hash = "sha256-BwuoBuWKHTnSwV8ubm5NqcddgxP5OMXuTl3zmwwKEsg=";
+          hash = "sha256-PtHvzMf9sKvrgWVT5XVCy4BbMklCKcpnJAE+WeE2Cgs=";
         };
 
         enableParallelBuilding = true;
