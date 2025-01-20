From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysstat: fix homepage url
Date: Mon, 20 Jan 2025 07:48:51 +0000
Message-ID: <375273.patch.09c99816a81d@nixpkgs.nixlore.dev>
In-Reply-To: <375273@nixpkgs.nixlore.dev>
References: <375273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375273/commits/09c99816a81d695d798c8f794b9b56388c2f6e19
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old URL seems broken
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
