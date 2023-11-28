From: "markuskowa" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libmbd: fix typo
Date: Tue, 28 Nov 2023 14:23:26 +0000
Message-ID: <270650.patch.46d88a276cab@nixpkgs.nixlore.dev>
In-Reply-To: <270650@nixpkgs.nixlore.dev>
References: <270650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270650/commits/46d88a276cabc9d198607f56dec9660e2095e2ef
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmbd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libmbd/package.nix b/pkgs/by-name/li/libmbd/package.nix
index e50641f6b8fd..ccb42ef49cfb 100644
--- a/pkgs/by-name/li/libmbd/package.nix
+++ b/pkgs/by-name/li/libmbd/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [ mpi ];
 
   meta = with lib; {
-    description = " Many-body dispersion library";
+    description = "Many-body dispersion library";
     homepage = "https://github.com/libmbd/libmbd";
     license = licenses.mpl20;
     platforms = platforms.linux;
