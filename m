From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libkrunfw: 4.0.0-unstable-2024-06-10 -> 4.2.0
Date: Fri, 26 Jul 2024 02:40:12 +0000
Message-ID: <330054.patch.53f1f531bc8a@nixpkgs.nixlore.dev>
In-Reply-To: <330054@nixpkgs.nixlore.dev>
References: <330054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330054/commits/53f1f531bc8a926684d6d4cd806c457cbf49e376
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/containers/libkrunfw/compare/12236fa4caa42423ff3081b6179aa0a5f37c67c9...v4.2.0
---
 pkgs/development/libraries/libkrunfw/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libkrunfw/default.nix b/pkgs/development/libraries/libkrunfw/default.nix
index 21b8918d75ec..ef9e43001198 100644
--- a/pkgs/development/libraries/libkrunfw/default.nix
+++ b/pkgs/development/libraries/libkrunfw/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libkrunfw";
-  version = "4.0.0-unstable-2024-06-10";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "libkrunfw";
-    rev = "12236fa4caa42423ff3081b6179aa0a5f37c67c9";
-    hash = "sha256-Vcbg2zBVMQsiAQF/cEEIRMqppMBVGnqUBlDquGzRBsc=";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-LaIyPk9QkxPFP169r6PqyBMpFujbQBlX77z63OqKGYc=";
   };
 
   kernelSrc = fetchurl {
