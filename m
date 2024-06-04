From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamPackages.steamcmd: fix hash
Date: Tue, 04 Jun 2024 23:40:20 +0000
Message-ID: <317317.patch.ccd06db59cdc@nixpkgs.nixlore.dev>
In-Reply-To: <317317@nixpkgs.nixlore.dev>
References: <317317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317317/commits/ccd06db59cdc550f914315d046423cf8b73dd79d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/steamcmd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/steamcmd.nix b/pkgs/games/steam/steamcmd.nix
index 69d5cd8a7863..e2b70697d829 100644
--- a/pkgs/games/steam/steamcmd.nix
+++ b/pkgs/games/steam/steamcmd.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://web.archive.org/web/20240521141411/https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz";
-    hash = "sha256-zr8ARr/QjPRdprwJSuR6o56/QVXl7eQTc7V5uPEHHnw=";
+    hash = "sha256-nLAz5JfLC/LQrXJDMiS4Rg99FwC6NdIrIRZcKpW+2fc=";
   };
 
   # The source tarball does not have a single top-level directory.
