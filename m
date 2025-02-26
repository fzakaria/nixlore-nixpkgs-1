From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkpd2: 2.0.6 -> 2.0.7
Date: Wed, 26 Feb 2025 03:06:05 +0000
Message-ID: <385161.patch.531fe70c8293@nixpkgs.nixlore.dev>
In-Reply-To: <385161@nixpkgs.nixlore.dev>
References: <385161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385161/commits/531fe70c829340c6d088bc4318e9bd82e3c3984e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix b/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix
index 3d2ef02739c4..ec2aa33679bf 100644
--- a/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix
+++ b/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix
@@ -5,13 +5,13 @@
 
 callPackage ../generic.nix rec {
   pname = "rkpd2";
-  version = "2.0.6";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "Zrp200";
     repo = "rkpd2";
     rev = "v${version}";
-    hash = "sha256-jwH0nEsv3agUCZt5Mhuv1JSeELOKfrsj3cnmAJsV9sM=";
+    hash = "sha256-JtfnIT8NJUHTCt1zGHqMwq9nlZNls+PrtTpOhuV1BJ4=";
   };
 
   desktopName = "Rat King Pixel Dungeon 2";
