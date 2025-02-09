From: "Viktor Illmer" <1476338+v-ji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] megatools: 1.11.3 -> 1.11.4
Date: Sun, 09 Feb 2025 11:23:40 +0000
Message-ID: <380603.patch.b474b5f2cfb7@nixpkgs.nixlore.dev>
In-Reply-To: <380603@nixpkgs.nixlore.dev>
References: <380603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380603/commits/b474b5f2cfb759a3b3fbe7672ad912bd65786cbe
X-GitHub-Login: v-ji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megatools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 8545e938de66..0038e4d8c343 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -16,12 +16,12 @@
 
 stdenv.mkDerivation rec {
   pname = "megatools";
-  version = "1.11.3";
+  version = "1.11.4";
 
   src = fetchgit {
     url = "https://xff.cz/git/megatools";
     rev = version;
-    hash = "sha256-z2BUSNXl0u+28TzhLmNjcgNVLBmr3m+FuRWr8o/EINw=";
+    hash = "sha256-pF87bphrlI0VYFXD8RMztGr+NqBSL6np/cldCbHiK7A=";
   };
 
   nativeBuildInputs = [
