From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luanti: 5.11.0 -> 5.11.0-rc1
Date: Sun, 23 Feb 2025 17:19:00 +0000
Message-ID: <384556.patch.134e7796933f@nixpkgs.nixlore.dev>
In-Reply-To: <384556@nixpkgs.nixlore.dev>
References: <384556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384556/commits/134e7796933f2e7dc3d0c2a0a030eac7c46ecea9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luanti/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index 4ad0536d5a9c..34651506d379 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luanti";
-  version = "5.11.0";
+  version = "5.11.0-rc1";
 
   src = fetchFromGitHub {
     owner = "minetest";
     repo = "minetest";
     tag = finalAttrs.version;
-    hash = "sha256-0PJK7sS2oFTNWex9rLTgVIqaRhwuUb6H5HIlVOGA08k=";
+    hash = "sha256-OUGCt/MawaGBh0KEFfeo8Yop6GenRn3xbjb2donNFtU=";
   };
 
   patches = [
