From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coin3d: unstable 2022-07-24 -> v4.0.1
Date: Sun, 26 Nov 2023 15:36:12 +0000
Message-ID: <270167.patch.2a3334ccd04e@nixpkgs.nixlore.dev>
In-Reply-To: <270167@nixpkgs.nixlore.dev>
References: <270167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270167/commits/2a3334ccd04ec6833cb6f4312857eb00d7e9ac58
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/coin3d/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/coin3d/default.nix b/pkgs/development/libraries/coin3d/default.nix
index 7675ddae378e..ea30c3595d33 100644
--- a/pkgs/development/libraries/coin3d/default.nix
+++ b/pkgs/development/libraries/coin3d/default.nix
@@ -8,15 +8,15 @@
 , libX11
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "coin";
-  version = "unstable-2022-07-27";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "coin3d";
     repo = "coin";
-    rev = "4c67945a58d2a6e5adb4d2332ab08007769130ef";
-    hash = "sha256-lXS7GxtoPsZe2SJfr0uY99Q0ZtYG0KFlauY1PBuFleo=";
+    rev = "v${version}";
+    hash = "sha256-r4dN+uoFEndRa/NFs6wYUhMcUN07CaTja6sNPaOnCIY=";
   };
 
   nativeBuildInputs = [ cmake ];
