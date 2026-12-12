From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] kiro-cli-unwrapped: 3.8.0 -> 3.10.2
Date: Sat, 12 Dec 2026 01:15:45 +0000
Message-ID: <601119.patch.936f314d800a@nixpkgs.nixlore.dev>
In-Reply-To: <601119@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119/commits/936f314d800ac370681cfbb5808193182bf500e9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro-cli-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
index 33aa8d5e9fa4..5193b4b37e2d 100644
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
@@ -14,7 +14,7 @@
 # That is handled by the kiro-cli package, which wraps this one in an FHS env.
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiro-cli-unwrapped";
-  version = "3.8.0";
+  version = "3.10.2";
 
   __structuredAttrs = true;
 
@@ -23,17 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
       # Since 3.0, macOS ships as a single universal tarball.
       darwin = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-universal-darwin.tar.gz";
-        hash = "sha256-9ga7uQuezIcp+ZFLvIXhd9bv5Hj4CYxQMSUnVcOy64c=";
+        hash = "sha256-H80BBlboVMcf2AZ0wcrWy9wLF7T0fkiLL/GaEOjm0aQ=";
       };
     in
     {
       x86_64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-zCnTD+syfAW4f5Kr3HE5YSWTbpegDDb3NOJiUqOlF4w=";
+        hash = "sha256-r5mHBBL0De/fgQJKVUZOemhE0ihAzCBvqH7bVS1eItA=";
       };
       aarch64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-VQ98FViiwHdG530ql5Q0Qxw+Y88SQOae/WoiJRUDMBs=";
+        hash = "sha256-xPu7fhhjLD+gVK/PANqEsL5C7x/YL8F9w3IE026RQk4=";
       };
       aarch64-darwin = darwin;
     }
