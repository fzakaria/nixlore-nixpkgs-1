From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goku: 0.7.2 -> 0.8.0
Date: Sun, 23 Feb 2025 18:45:11 +0000
Message-ID: <384578.patch.d05c2b7b1430@nixpkgs.nixlore.dev>
In-Reply-To: <384578@nixpkgs.nixlore.dev>
References: <384578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384578/commits/d05c2b7b1430c91d7b8657184650d671b3bafb3c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yqrashawn/GokuRakuJoudo/releases/tag/v0.8.0
Diff: https://github.com/yqrashawn/GokuRakuJoudo/compare/v0.7.2...v0.8.0
---
 pkgs/by-name/go/goku/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goku/package.nix b/pkgs/by-name/go/goku/package.nix
index 70f76836709d..2411355a6359 100644
--- a/pkgs/by-name/go/goku/package.nix
+++ b/pkgs/by-name/go/goku/package.nix
@@ -9,18 +9,18 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "goku";
-  version = "0.7.2";
+  version = "0.8.0";
 
   src =
     if stdenvNoCC.hostPlatform.isAarch64 then
       fetchurl {
         url = "https://github.com/yqrashawn/GokuRakuJoudo/releases/download/v${finalAttrs.version}/goku-arm.zip";
-        hash = "sha256-mjz1JD12U23Pi8kumELtT9ENhXpX8Db4LUS3DOtP5GM=";
+        hash = "sha256-yRLxUfAQZ+rE7/42wnjls6UnT+vb/b5Y3lVWujZGEAg=";
       }
     else
       fetchurl {
         url = "https://github.com/yqrashawn/GokuRakuJoudo/releases/download/v${finalAttrs.version}/goku.zip";
-        hash = "sha256-8HdIwtpzR6O2WCbMYIJ6PHcM27Xmb+4Tc5Fmjl0dABQ=";
+        hash = "sha256-hbk7QF0kTeBcot4OFV/yhVOUV/OpE44d/7nofdoBipg=";
       };
 
   nativeBuildInputs = [ unzip ];
