From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] xcbuild: 0.1.2-pre -> 0.1.1-unstable-2019-11-20
Date: Thu, 10 Oct 2024 22:38:02 +0000
Message-ID: <347814.patch.75bc428cf242@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/75bc428cf2428e275d36daba7e9aea85a6edceba
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcbuild is archived and will never be updated, so bump it to the last
commit in the repo.
---
 pkgs/by-name/xc/xcbuild/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index f08cf4328576..7b574aa91994 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -69,16 +69,12 @@ stdenv.mkDerivation (finalAttrs: {
     "xcrun"
   ];
 
-  # Once a version is released that includes
-  # https://github.com/facebook/xcbuild/commit/183c087a6484ceaae860c6f7300caf50aea0d710,
-  # we can stop doing this -pre thing.
-  version = "0.1.2-pre";
-
+  version = "0.1.1-unstable-2019-11-20";
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "xcbuild";
-    rev = "32b9fbeb69bfa2682bd0351ec2f14548aaedd554";
-    sha256 = "1xxwg2849jizxv0g1hy0b1m3i7iivp9bmc4f5pi76swsn423d41m";
+    rev = "dbaee552d2f13640773eb1ad3c79c0d2aca7229c";
+    hash = "sha256-7mvSuRCWU/LlIBdmnC59F4SSzJPEcQhlmEK13PNe1xc=";
   };
 
   patches = [
