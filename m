From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fizz: 2025.10.13.00 -> 2025.12.22.00
Date: Sat, 01 Mar 2025 09:29:24 +0000
Message-ID: <386019.patch.1ef8fab2e03b@nixpkgs.nixlore.dev>
In-Reply-To: <386019@nixpkgs.nixlore.dev>
References: <386019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386019/commits/1ef8fab2e03b26198f8d34f1dfda0c2e128be5a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fizz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 47871e1eb4bf..21198510265c 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fizz";
-  version = "2025.10.13.00";
+  version = "2025.12.22.00";
 
   outputs = [
     "bin"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookincubator";
     repo = "fizz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MNkPf289QGZ1x6Yr2E8vnlCFan94Opjiw6RItodWGaw=";
+    hash = "sha256-NzqztQzgVsPoLZr+m3XlidnACuYD9vX4eB1IUbAccmw=";
   };
 
   patches = [
