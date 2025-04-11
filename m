From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picolibc: 1.8.9 -> 1.8.9-2
Date: Fri, 11 Apr 2025 12:44:06 +0000
Message-ID: <397929.patch.0d46095c4cc9@nixpkgs.nixlore.dev>
In-Reply-To: <397929@nixpkgs.nixlore.dev>
References: <397929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397929/commits/0d46095c4cc99169673af54b34c7b199b05607a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolibc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picolibc/package.nix b/pkgs/by-name/pi/picolibc/package.nix
index afc7a140b819..e870fbe3d3f3 100644
--- a/pkgs/by-name/pi/picolibc/package.nix
+++ b/pkgs/by-name/pi/picolibc/package.nix
@@ -96,7 +96,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "picolibc";
-  version = "1.8.9";
+  version = "1.8.9-2";
   strictDeps = true;
 
   outputs = [
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "picolibc";
     repo = finalAttrs.pname;
     tag = finalAttrs.version;
-    hash = "sha256-W1zK9mLMfi5pbOpbSLxiB2qKdiyNjOSQu96NM94/fcY=";
+    hash = "sha256-djOZKkinsaaYD4tUEA6mKdo+5em0GP1/+rI0mIm7Vs8=";
   };
 
   nativeBuildInputs = [
