From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: 2.16 -> 2.16.1
Date: Tue, 14 Jan 2025 15:24:53 +0000
Message-ID: <373758.patch.6c5d147426b0@nixpkgs.nixlore.dev>
In-Reply-To: <373758@nixpkgs.nixlore.dev>
References: <373758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373758/commits/6c5d147426b03915c64eff140bc767a284fa7b39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.nic.cz/labs/bird/-/blob/v2.16.1/NEWS
(cherry picked from commit 39c7495c44d2afdada0e3b9478f7fd1d180fa0a8)
---
 pkgs/by-name/bi/bird/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird/package.nix b/pkgs/by-name/bi/bird/package.nix
index 29aa83416ddc..238af5251a96 100644
--- a/pkgs/by-name/bi/bird/package.nix
+++ b/pkgs/by-name/bi/bird/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bird";
-  version = "2.16";
+  version = "2.16.1";
 
   src = fetchurl {
     url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
-    hash = "sha256-ZikRApOvbxcnlnEh1k+cjclO1hgcTvix3FHH/dZphxw=";
+    hash = "sha256-9uWcvMrKYmaK6gIGhyS9QnuexEnH4PD8VoFQOYjHNbQ=";
   };
 
   nativeBuildInputs = [
