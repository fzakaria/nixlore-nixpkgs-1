From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lftp: 4.9.2 -> 4.9.3
Date: Tue, 03 Dec 2024 18:43:16 +0000
Message-ID: <361518.patch.bb9e37bad160@nixpkgs.nixlore.dev>
In-Reply-To: <361518@nixpkgs.nixlore.dev>
References: <361518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361518/commits/bb9e37bad160930e09cc8011e732b0d26c44f50f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34ba4e87ce089c43939b18899996fe564549521b)
---
 pkgs/by-name/lf/lftp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lf/lftp/package.nix b/pkgs/by-name/lf/lftp/package.nix
index 482347a5ab98..1d25888f5d38 100644
--- a/pkgs/by-name/lf/lftp/package.nix
+++ b/pkgs/by-name/lf/lftp/package.nix
@@ -2,14 +2,14 @@
 
 stdenv.mkDerivation rec {
   pname = "lftp";
-  version = "4.9.2";
+  version = "4.9.3";
 
   src = fetchurl {
     urls = [
       "https://lftp.yar.ru/ftp/${pname}-${version}.tar.xz"
       "https://ftp.st.ryukoku.ac.jp/pub/network/ftp/lftp/${pname}-${version}.tar.xz"
       ];
-    sha256 = "03b7y0h3mf4jfq5y8zw6hv9v44z3n6i8hc1iswax96y3z7sc85y5";
+    sha256 = "sha256-lucZnXk1vjPPaxFh6VWyqrQKt37N8qGc6k/BGT9Fftw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
