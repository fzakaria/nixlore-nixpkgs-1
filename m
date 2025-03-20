From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luanti: 5.13.0 -> 5.14.0-rc1
Date: Thu, 20 Mar 2025 11:44:32 +0000
Message-ID: <391545.patch.cf9cd42390fe@nixpkgs.nixlore.dev>
In-Reply-To: <391545@nixpkgs.nixlore.dev>
References: <391545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391545/commits/cf9cd42390fe2244c22b40e1eff6ce0656fd4780
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luanti/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luanti/package.nix b/pkgs/by-name/lu/luanti/package.nix
index 51dc07907881..c3c401ff93bc 100644
--- a/pkgs/by-name/lu/luanti/package.nix
+++ b/pkgs/by-name/lu/luanti/package.nix
@@ -39,13 +39,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luanti";
-  version = "5.13.0";
+  version = "5.14.0-rc1";
 
   src = fetchFromGitHub {
     owner = "luanti-org";
     repo = "luanti";
     tag = finalAttrs.version;
-    hash = "sha256-TvI0+G7bRwwkEegv/AN4aBIN05M1AnWsaYD4lr3VTb8=";
+    hash = "sha256-8TWqsPq8WvEFGgINfjNuPrHKGplKro4gJA5ZnMfC/Kk=";
   };
 
   patches = [
