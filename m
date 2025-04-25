From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] jetbrains-toolbox: 2.5.1.34629 -> 2.5.3.37797
Date: Fri, 25 Apr 2025 09:54:06 +0000
Message-ID: <401694.patch.b666152be4e9@nixpkgs.nixlore.dev>
In-Reply-To: <401694@nixpkgs.nixlore.dev>
References: <401694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401694/commits/b666152be4e9d83dd3b94c50528cc5230c7bc644
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00266d92665706645e97d9c7b5a6911bcb52c521)
---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 7610bffd00a3..fed644312822 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -13,11 +13,11 @@
 }:
 let
   pname = "jetbrains-toolbox";
-  version = "2.5.1.34629";
+  version = "2.5.3.37797";
 
   src = fetchzip {
     url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
-    hash = "sha256-YaMlvgktoa738grHarJX2Uh5PZ7qHuASyJBcUhMssEI=";
+    hash = "sha256-BMSVigKiR7HgBqaebKvBk0OnyqiYQk562IIzN/6xu2I=";
     stripRoot = false;
   };
 
