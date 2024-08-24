From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mawk: 1.3.4-20240622 -> 1.3.4-20240819
Date: Sat, 24 Aug 2024 14:00:56 +0000
Message-ID: <337017.patch.9aace02bfa36@nixpkgs.nixlore.dev>
In-Reply-To: <337017@nixpkgs.nixlore.dev>
References: <337017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337017/commits/9aace02bfa360202f680ce1358538fe00a7e0fa4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mawk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
index e80c75a9f66e..f189ba5f035c 100644
--- a/pkgs/by-name/ma/mawk/package.nix
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -8,14 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mawk";
-  version = "1.3.4-20240622";
+  version = "1.3.4-20240819";
 
   src = fetchurl {
     urls = [
       "https://invisible-mirror.net/archives/mawk/mawk-${finalAttrs.version}.tgz"
       "ftp://ftp.invisible-island.net/mawk/mawk-${finalAttrs.version}.tgz"
     ];
-    hash = "sha256-TpF+h6ep+692mVeEpLC13A3ZVLl30JgwMPePagexp2U=";
+    hash = "sha256-bh/ejuetilwVOCMWhj/WtMbSP6t4HdWrAXf/o+6arlw=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
