From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] croc: remove inactive maintainer; nixos/tests/croc: match maintainer with package
Date: Mon, 02 Sep 2024 01:58:46 +0000
Message-ID: <338918.patch.fc264c25c2fe@nixpkgs.nixlore.dev>
In-Reply-To: <338918@nixpkgs.nixlore.dev>
References: <338918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338918/commits/fc264c25c2fe4edec0712ff52027715875ad330c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/croc.nix                   | 2 +-
 pkgs/tools/networking/croc/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/croc.nix b/nixos/tests/croc.nix
index 5d709eb3d1cb..ea14c59446a1 100644
--- a/nixos/tests/croc.nix
+++ b/nixos/tests/croc.nix
@@ -7,7 +7,7 @@ let
 in {
   name = "croc";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ hax404 julm ];
+    maintainers = [ equirosa SuperSandro2000 ];
   };
 
   nodes = {
diff --git a/pkgs/tools/networking/croc/default.nix b/pkgs/tools/networking/croc/default.nix
index 817917aaf032..ce301d0e3416 100644
--- a/pkgs/tools/networking/croc/default.nix
+++ b/pkgs/tools/networking/croc/default.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
     '';
     homepage = "https://github.com/schollz/croc";
     license = licenses.mit;
-    maintainers = with maintainers; [ hugoreeves equirosa SuperSandro2000 ];
+    maintainers = with maintainers; [ equirosa SuperSandro2000 ];
     mainProgram = "croc";
   };
 }
