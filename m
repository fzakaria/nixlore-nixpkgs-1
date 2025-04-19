From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-multiple-choice: 1.6.0 -> 1.7.0
Date: Sat, 19 Apr 2025 01:00:04 +0000
Message-ID: <399906.patch.9bd8efc15be6@nixpkgs.nixlore.dev>
In-Reply-To: <399906@nixpkgs.nixlore.dev>
References: <399906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399906/commits/9bd8efc15be61ad09ad6745adbdad582c5f2b076
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index b6cc032bb152..85820918503f 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -25,11 +25,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "auto-multiple-choice";
-  version = "1.6.0";
+  version = "1.7.0";
   src = fetchurl {
     url = "https://download.auto-multiple-choice.net/${pname}_${version}_dist.tar.gz";
-    # before 1.6.0, the URL pattern used "precomp" instead of "dist".    ^^^^
-    sha256 = "sha256-I9Xw1BN8ZSQhi5F1R3axHBKE6tnaCNk8k5tts6LoMjY=";
+    # before 1.7.0, the URL pattern used "precomp" instead of "dist".    ^^^^
+    sha256 = "sha256-37kWqgdvZopvNSU6LA/FmY2wfSJz3rRSlaQF2HSbdmA=";
   };
 
   # There's only the Makefile
