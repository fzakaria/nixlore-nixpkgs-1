From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] btar: update homepage
Date: Sat, 04 Jan 2025 18:27:09 +0000
Message-ID: <370930.patch.aabacf63f993@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/aabacf63f99338d5679752378d72a79f066fe093
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bt/btar/package.nix b/pkgs/by-name/bt/btar/package.nix
index 9c92464bf481..2109d92ab884 100644
--- a/pkgs/by-name/bt/btar/package.nix
+++ b/pkgs/by-name/bt/btar/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     description = "Tar-compatible block-based archiver";
     mainProgram = "btar";
     license = lib.licenses.gpl3Plus;
-    homepage = "https://viric.name/cgi-bin/btar";
+    homepage = "https://briantracy.xyz/writing/btar.html";
     platforms = platforms.all;
     maintainers = [ ];
   };
