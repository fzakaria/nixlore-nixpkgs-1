From: "Anders Rytter Hansen" <andersr+github@rytter.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitnuro: Update meta.platforms
Date: Fri, 22 Mar 2024 16:14:43 +0000
Message-ID: <298099.patch.5e97d1fcf03e@nixpkgs.nixlore.dev>
In-Reply-To: <298099@nixpkgs.nixlore.dev>
References: <298099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298099/commits/5e97d1fcf03ee216610f58a37737b28d6ee734bd
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specified jar file is only for x86-64, hence specifying that under meta.platforms.
---
 pkgs/applications/version-management/gitnuro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gitnuro/default.nix b/pkgs/applications/version-management/gitnuro/default.nix
index 664baff44766..d59287db4bb9 100644
--- a/pkgs/applications/version-management/gitnuro/default.nix
+++ b/pkgs/applications/version-management/gitnuro/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     description = "A FOSS Git multiplatform client based on Compose and JGit";
     homepage = "https://gitnuro.com/";
     license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ zendo ];
     mainProgram = "gitnuro";
   };
