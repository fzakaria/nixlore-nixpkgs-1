From: "rjpc" <ryan@rjpc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add rjpcasalino.
Date: Fri, 12 Jan 2024 05:53:26 +0000
Message-ID: <280429.patch.296b83832834@nixpkgs.nixlore.dev>
In-Reply-To: <280429@nixpkgs.nixlore.dev>
References: <280429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280429/commits/296b83832834ccfbd17fbedaa81cfe3896fd7254
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add myself as maintainer of iortcw.
---
 maintainers/maintainer-list.nix | 6 ++++++
 pkgs/games/iortcw/sp.nix        | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ea25cce88639..b8761408bc5a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15800,6 +15800,12 @@
     githubId = 7221768;
     name = "Andika Demas Riyandi";
   };
+  rjpcasalino = {
+    email = "ryan@rjpc.net";
+    github = "rjpcasalino";
+    githubId = 12821230;
+    name = "Ryan J.P. Casalino";
+  };
   rkitover = {
     email = "rkitover@gmail.com";
     github = "rkitover";
diff --git a/pkgs/games/iortcw/sp.nix b/pkgs/games/iortcw/sp.nix
index 66944c49ddd4..a61cb05c3319 100644
--- a/pkgs/games/iortcw/sp.nix
+++ b/pkgs/games/iortcw/sp.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
     homepage = src.meta.homepage;
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ rjpcasalino ];
   };
 }
