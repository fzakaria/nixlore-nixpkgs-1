From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] cvsps: update homepage
Date: Sun, 05 Jan 2025 18:12:17 +0000
Message-ID: <371209.patch.a0936b7bfc09@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/a0936b7bfc0925fce1e306e87ab82bdc185ada0c
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cv/cvsps/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cv/cvsps/package.nix b/pkgs/by-name/cv/cvsps/package.nix
index cd2d043539d4..055ade25d49e 100644
--- a/pkgs/by-name/cv/cvsps/package.nix
+++ b/pkgs/by-name/cv/cvsps/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
       changes made to a collection of files, and all committed at the
       same time (using a single "cvs commit" command).
     '';
-    homepage = "http://www.cobite.com/cvsps/";
+    homepage = "https://sourceforge.net/projects/cvsps/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
     mainProgram = "cvsps";
