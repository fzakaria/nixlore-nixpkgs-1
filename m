From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdcc: bump to v4.3.0
Date: Sun, 05 Nov 2023 18:41:29 +0000
Message-ID: <265706.patch.9e2304f0f707@nixpkgs.nixlore.dev>
In-Reply-To: <265706@nixpkgs.nixlore.dev>
References: <265706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265706/commits/9e2304f0f707a41404d2f0bded9adfa5afcb1e80
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sdcc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/sdcc/default.nix b/pkgs/development/compilers/sdcc/default.nix
index 5e5a0bee51fc..35b070c81412 100644
--- a/pkgs/development/compilers/sdcc/default.nix
+++ b/pkgs/development/compilers/sdcc/default.nix
@@ -8,11 +8,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sdcc";
-  version = "4.2.0";
+  version = "4.3.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/sdcc/sdcc-src-${version}.tar.bz2";
-    sha256 = "sha256-tJuuHSO81gV6gsT/5WE/nNDLz9HpQOnYTEv+nfCowFM=";
+    sha256 = "sha256-Km/A8CEIAQPa85OsDv6ozg9en+IUDc4wuZkoLIHIk80=";
   };
 
   enableParallelBuilding = true;
