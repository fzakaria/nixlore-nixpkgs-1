From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkrzw: 1.0.31 -> 1.0.32
Date: Tue, 03 Dec 2024 00:06:59 +0000
Message-ID: <361271.patch.9e1ac6e5e57b@nixpkgs.nixlore.dev>
In-Reply-To: <361271@nixpkgs.nixlore.dev>
References: <361271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361271/commits/9e1ac6e5e57b552389b1c5b2007e5ab495ff7a16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkrzw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkrzw/package.nix b/pkgs/by-name/tk/tkrzw/package.nix
index 6470924a9ce2..b79ecec9c623 100644
--- a/pkgs/by-name/tk/tkrzw/package.nix
+++ b/pkgs/by-name/tk/tkrzw/package.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tkrzw";
-  version = "1.0.31";
+  version = "1.0.32";
   # TODO: defeat multi-output reference cycles
 
   src = fetchurl {
     url = "https://dbmx.net/tkrzw/pkg/tkrzw-${version}.tar.gz";
-    hash = "sha256-7FdHglIBTHGKRt66WNTGEe5qUcrIyTYPrnuVrUc8l08=";
+    hash = "sha256-00BN+saJhjK2l4DA8JlMX2upYhkaYcmw9LU7qLsncxw=";
   };
 
   postPatch = ''
