From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: 136.1.5 -> 136.1.6
Date: Mon, 26 May 2025 00:09:00 +0000
Message-ID: <410953.patch.7ea48863d60d@nixpkgs.nixlore.dev>
In-Reply-To: <410953@nixpkgs.nixlore.dev>
References: <410953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410953/commits/7ea48863d60dea919cd8ae1a7a235c5dcd78d3d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcef/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libcef/default.nix b/pkgs/development/libraries/libcef/default.nix
index bbf0dab452fb..f8ce4771f886 100644
--- a/pkgs/development/libraries/libcef/default.nix
+++ b/pkgs/development/libraries/libcef/default.nix
@@ -92,14 +92,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcef";
-  version = "136.1.5";
-  gitRevision = "723b52b";
-  chromiumVersion = "136.0.7103.93";
+  version = "136.1.6";
+  gitRevision = "1ac1b14";
+  chromiumVersion = "136.0.7103.114";
   buildType = "Release";
 
   srcHash = selectSystem {
-    aarch64-linux = "sha256-e8/cqb44ZmsPYdN16VOjf7eQOGwhrSEqpwfX5fRSYr0=";
-    x86_64-linux = "sha256-XTKU3Z4S3BALBeW9qr/cFRAgz2MyHFlei7bW6el0sS8=";
+    aarch64-linux = "sha256-PC6vwjusN4GQJvwYEuBtXVkwhhdnEePcXR435pRnB6w=";
+    x86_64-linux = "sha256-Uq17X9psYzetSYQvXm62+9+XugCW3tGxnqGVsj6Hogs=";
   };
 
   src = fetchurl {
