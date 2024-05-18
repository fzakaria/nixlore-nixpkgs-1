From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gnutar: add RossComputerGuy as maintainer
Date: Sat, 18 May 2024 05:00:16 +0000
Message-ID: <312593.patch.58b704661144@nixpkgs.nixlore.dev>
In-Reply-To: <312593@nixpkgs.nixlore.dev>
References: <312593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312593/commits/58b704661144f3d351a8e31ba73594dd2cb2b6f8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/gnutar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
index 331d977147b2..34615d7e8bed 100644
--- a/pkgs/tools/archivers/gnutar/default.nix
+++ b/pkgs/tools/archivers/gnutar/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
 
     license = lib.licenses.gpl3Plus;
 
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
     mainProgram = "tar";
     platforms = lib.platforms.all;
 
