From: "Julien DIOT" <jd42-git@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.vegan: removed from `packagesRequiringX` list
Date: Wed, 12 Jun 2024 02:27:29 +0000
Message-ID: <319204.patch.149f81c8d00e@nixpkgs.nixlore.dev>
In-Reply-To: <319204@nixpkgs.nixlore.dev>
References: <319204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319204/commits/149f81c8d00e5053308b5f225cf6bbabaeee79e7
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

R-packages requiring X are broken on darwin platform. It is therefore
relatively important to keep this list up-to-date to let MacOS users
being able to install them.
---
 pkgs/development/r-modules/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ce5f581be1bc..19e797d4b1f2 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -934,7 +934,6 @@ let
     "uHMM"
     "vcdExtra"
     "VecStatGraphs3D"
-    "vegan"
     "vegan3d"
     "vegclust"
     "x12GUI"
