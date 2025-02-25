From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libvisual: update homepage
Date: Tue, 25 Feb 2025 00:43:54 +0000
Message-ID: <384912.patch.4f523a6a6adc@nixpkgs.nixlore.dev>
In-Reply-To: <384912@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912/commits/4f523a6a6adc1ce7f02f8f8e6c1a6badd9c48dfa
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvisual/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
index 1830e7ef040c..a16af75bc4bb 100644
--- a/pkgs/by-name/li/libvisual/package.nix
+++ b/pkgs/by-name/li/libvisual/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Abstraction library for audio visualisations";
-    homepage = "https://sourceforge.net/projects/libvisual/";
+    homepage = "http://libvisual.org/";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
