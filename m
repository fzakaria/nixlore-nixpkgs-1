From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] sysstat: update homepage
Date: Sun, 05 Jan 2025 18:12:13 +0000
Message-ID: <371209.patch.1b73a3f88f91@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/1b73a3f88f91120959fd49864d8c823029e91192
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysstat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/sysstat/package.nix b/pkgs/by-name/sy/sysstat/package.nix
index a2f59f04fe4a..d8651425fea7 100644
--- a/pkgs/by-name/sy/sysstat/package.nix
+++ b/pkgs/by-name/sy/sysstat/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     mainProgram = "iostat";
-    homepage = "http://sebastien.godard.pagesperso-orange.fr/";
+    homepage = "https://sysstat.github.io/";
     description = "Collection of performance monitoring tools for Linux (such as sar, iostat and pidstat)";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
