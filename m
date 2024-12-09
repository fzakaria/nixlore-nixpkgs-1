From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: 2.15.1 -> 2.16
Date: Mon, 09 Dec 2024 23:56:59 +0000
Message-ID: <363761.patch.7818c2176470@nixpkgs.nixlore.dev>
In-Reply-To: <363761@nixpkgs.nixlore.dev>
References: <363761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363761/commits/7818c2176470a5b7d1a550f6af53ec5d7cc72a1d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v2.16/NEWS
(cherry picked from commit e7cb26c6e0abd90e7dc0fd330bf66e33af5f5dae)
---
 pkgs/by-name/bi/bird/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird/package.nix b/pkgs/by-name/bi/bird/package.nix
index b1e3c09db214..70a55af9829d 100644
--- a/pkgs/by-name/bi/bird/package.nix
+++ b/pkgs/by-name/bi/bird/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bird";
-  version = "2.15.1";
+  version = "2.16";
 
   src = fetchurl {
     url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
-    hash = "sha256-SOhcYi3hZHVsEy6netGoqVzJ/QE3/9DYgnRlic51x10=";
+    hash = "sha256-ZikRApOvbxcnlnEh1k+cjclO1hgcTvix3FHH/dZphxw=";
   };
 
   nativeBuildInputs = [ flex bison ];
