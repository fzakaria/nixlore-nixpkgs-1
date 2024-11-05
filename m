From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spacebar: format
Date: Tue, 05 Nov 2024 03:09:35 +0000
Message-ID: <353749.patch.215b30238e60@nixpkgs.nixlore.dev>
In-Reply-To: <353749@nixpkgs.nixlore.dev>
References: <353749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353749/commits/215b30238e606155f93af78d877f56a42795cfd5
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/spacebar/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/spacebar/default.nix b/pkgs/os-specific/darwin/spacebar/default.nix
index 051bbfc46c15..3fa7ccacf77d 100644
--- a/pkgs/os-specific/darwin/spacebar/default.nix
+++ b/pkgs/os-specific/darwin/spacebar/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, Carbon, Cocoa, ScriptingBridge, SkyLight }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  Carbon,
+  Cocoa,
+  ScriptingBridge,
+  SkyLight,
+}:
 
 stdenv.mkDerivation rec {
   pname = "spacebar";
@@ -11,7 +19,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-4LiG43kPZtsm7SQ/28RaGMpYsDshCaGvc1mouPG3jFM=";
   };
 
-  buildInputs = [ Carbon Cocoa ScriptingBridge SkyLight ];
+  buildInputs = [
+    Carbon
+    Cocoa
+    ScriptingBridge
+    SkyLight
+  ];
 
   installPhase = ''
     mkdir -p $out/bin
