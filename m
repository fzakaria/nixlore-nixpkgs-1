From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] pcb: update homepage
Date: Sat, 04 Jan 2025 18:27:16 +0000
Message-ID: <370930.patch.0875205abbf5@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/0875205abbf50272560f8341e3e6d6d95005c31f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pc/pcb/package.nix b/pkgs/by-name/pc/pcb/package.nix
index 1dd1be7f912a..e81c92f9cd56 100644
--- a/pkgs/by-name/pc/pcb/package.nix
+++ b/pkgs/by-name/pc/pcb/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Printed Circuit Board editor";
-    homepage = "http://pcb.geda-project.org/";
+    homepage = "https://sourceforge.net/projects/pcb/";
     maintainers = with maintainers; [ mog ];
     platforms = platforms.linux;
     license = licenses.gpl2;
