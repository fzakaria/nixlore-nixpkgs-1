From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtester: 4.7.0 -> 4.7.1
Date: Fri, 03 Jan 2025 17:58:27 +0000
Message-ID: <370681.patch.cf837ebe9208@nixpkgs.nixlore.dev>
In-Reply-To: <370681@nixpkgs.nixlore.dev>
References: <370681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370681/commits/cf837ebe92085575ad57fbd8642fb38e197ac697
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtester/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtester/package.nix b/pkgs/by-name/me/memtester/package.nix
index 557ff9d6c94f..7ced9be0a7bb 100644
--- a/pkgs/by-name/me/memtester/package.nix
+++ b/pkgs/by-name/me/memtester/package.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "memtester";
-  version = "4.7.0";
+  version = "4.7.1";
 
   preConfigure = ''
     echo "$CC" > conf-cc
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://pyropus.ca/software/memtester/old-versions/memtester-${version}.tar.gz";
-    sha256 = "sha256-MycYBfiqMMEZ+79exOeimOn0wrydLZMCAio+0wHrcCg=";
+    sha256 = "sha256-5CfeZj970i0evuivElBqhSwBC9T8vKHg5rApctKYtbs=";
   };
 
   installFlags = [ "INSTALLPATH=$(out)" ];
