From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x2goserver: 4.1.0.3 -> 4.1.0.5
Date: Fri, 20 Jun 2025 02:31:47 +0000
Message-ID: <418311.patch.7a6cba3a9dd2@nixpkgs.nixlore.dev>
In-Reply-To: <418311@nixpkgs.nixlore.dev>
References: <418311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418311/commits/7a6cba3a9dd26354d354aacba01b725422ca6641
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x2goserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index 37a19b0a063c..70ddc111b241 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -29,11 +29,11 @@
 
 let
   pname = "x2goserver";
-  version = "4.1.0.3";
+  version = "4.1.0.5";
 
   src = fetchurl {
     url = "https://code.x2go.org/releases/source/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "Z3aqo1T1pE40nws8F21JiMiKYYwu30bJijeuicBp3NA=";
+    hash = "sha256-Q1vbB84iQZ2eRWDf+Kyn+utrNgkdVayrwXZCm5Ia65Y=";
   };
 
   x2go-perl = perlPackages.buildPerlPackage {
