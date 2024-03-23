From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] cbftp: update homepage
Date: Sat, 23 Mar 2024 20:47:07 +0000
Message-ID: <298443.patch.3f62daed7a82@nixpkgs.nixlore.dev>
In-Reply-To: <298443@nixpkgs.nixlore.dev>
References: <298443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298443/commits/3f62daed7a82ca5c249a4fd5925262e8abac9665
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cbftp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/cbftp/default.nix b/pkgs/tools/networking/cbftp/default.nix
index 5709acb02ddb..81335a0f7adb 100644
--- a/pkgs/tools/networking/cbftp/default.nix
+++ b/pkgs/tools/networking/cbftp/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "1173";
 
   src = fetchurl {
-    url = "https://cbftp.eu/${pname}-r${version}.tar.gz";
+    url = "https://cbftp.glftpd.io/${pname}-r${version}.tar.gz";
     hash = "sha256-DE6fnLzWsx6Skz2LRJAaijjIqrYFB8/HPp45P5CcEc8=";
   };
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://cbftp.eu/";
+    homepage = "https://cbftp.glftpd.io/";
     description = " An advanced multi-purpose FTP/FXP client";
     longDescription = ''
       Cbftp is an advanced multi-purpose FTP/FXP client that focuses on
