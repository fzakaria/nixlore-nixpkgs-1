From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luanti: 5.10.0 -> 5.11.0-rc1
Date: Sun, 09 Feb 2025 19:44:40 +0000
Message-ID: <380709.patch.bb3b1f78324f@nixpkgs.nixlore.dev>
In-Reply-To: <380709@nixpkgs.nixlore.dev>
References: <380709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380709/commits/bb3b1f78324f8c69d029595adae015a9e08a5969
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luanti/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index 4f895a586999..3c5aafa70298 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luanti";
-  version = "5.10.0";
+  version = "5.11.0-rc1";
 
   src = fetchFromGitHub {
     owner = "minetest";
     repo = "minetest";
     rev = finalAttrs.version;
-    hash = "sha256-sumwm8mJghpSriVflMQSHQM4BTmAhfI/Wl/FroLTVts=";
+    hash = "sha256-OUGCt/MawaGBh0KEFfeo8Yop6GenRn3xbjb2donNFtU=";
   };
 
   patches = [
