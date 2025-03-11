From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkpd2: 2.0.7 -> 2.0.8
Date: Tue, 11 Mar 2025 08:07:46 +0000
Message-ID: <388917.patch.04703de13c5a@nixpkgs.nixlore.dev>
In-Reply-To: <388917@nixpkgs.nixlore.dev>
References: <388917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388917/commits/04703de13c5ae8a3439b68854856d8b92b08d011
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix b/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix
index ec2aa33679bf..747162444a13 100644
--- a/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix
+++ b/pkgs/games/shattered-pixel-dungeon/rkpd2/default.nix
@@ -5,13 +5,13 @@
 
 callPackage ../generic.nix rec {
   pname = "rkpd2";
-  version = "2.0.7";
+  version = "2.0.8";
 
   src = fetchFromGitHub {
     owner = "Zrp200";
     repo = "rkpd2";
     rev = "v${version}";
-    hash = "sha256-JtfnIT8NJUHTCt1zGHqMwq9nlZNls+PrtTpOhuV1BJ4=";
+    hash = "sha256-jM4CtC3AVXXBjHAfeDp4dFomDpRl76DhD+q9vIAeEhA=";
   };
 
   desktopName = "Rat King Pixel Dungeon 2";
