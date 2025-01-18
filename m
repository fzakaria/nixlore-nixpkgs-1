From: "TomatoCream" <dingfengwong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Format with nixfmt
Date: Sat, 18 Jan 2025 15:17:37 +0000
Message-ID: <374826.patch.fcbbed15dd68@nixpkgs.nixlore.dev>
In-Reply-To: <374826@nixpkgs.nixlore.dev>
References: <374826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374826/commits/fcbbed15dd688a0634a0fb35a1370c99c4efc1a8
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron-cpp/package.nix | 3 +--
 pkgs/by-name/ae/aeron/package.nix     | 9 +++------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ae/aeron-cpp/package.nix b/pkgs/by-name/ae/aeron-cpp/package.nix
index d47d938469e1..716fe8d6ee1b 100644
--- a/pkgs/by-name/ae/aeron-cpp/package.nix
+++ b/pkgs/by-name/ae/aeron-cpp/package.nix
@@ -36,7 +36,6 @@ let
   sbeAll = sbeAll_1_34_1;
 
 in
-
 stdenv.mkDerivation {
   pname = "aeron-cpp";
   inherit version;
@@ -117,7 +116,7 @@ stdenv.mkDerivation {
 
     mkdir --parents "$out"
     cp --archive --verbose --target-directory="$out" install/*
-    
+
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index 5c8eba634029..47fc25cdcc09 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -1,4 +1,5 @@
 {
+
   lib,
   stdenv,
   fetchMavenArtifact,
@@ -95,9 +96,7 @@ stdenv.mkDerivation {
     aeronSamples
   ];
 
-  nativeBuildInputs = [
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   dontUnpack = true;
   dontConfigure = true;
@@ -140,8 +139,6 @@ stdenv.mkDerivation {
     license = licenses.asl20;
     mainProgram = "${pname}-media-driver";
     maintainers = [ maintainers.vaci ];
-    sourceProvenance = [
-      sourceTypes.binaryBytecode
-    ];
+    sourceProvenance = [ sourceTypes.binaryBytecode ];
   };
 }
