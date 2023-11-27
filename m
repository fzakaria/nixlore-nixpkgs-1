From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] php81Extensions.apcu: 5.1.22 -> 5.1.23
Date: Mon, 27 Nov 2023 02:55:14 +0000
Message-ID: <270331.patch.ea4836f69ae2@nixpkgs.nixlore.dev>
In-Reply-To: <270331@nixpkgs.nixlore.dev>
References: <270331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270331/commits/ea4836f69ae2b8ba1b1980aa7f9584e9f30a234b
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/apcu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index ffb3ef3771bc..737ef933a8f4 100644
--- a/pkgs/development/php-packages/apcu/default.nix
+++ b/pkgs/development/php-packages/apcu/default.nix
@@ -1,7 +1,7 @@
 { buildPecl, lib, pcre2, fetchFromGitHub, php, fetchpatch }:
 
 let
-  version = "5.1.22";
+  version = "5.1.23";
 in buildPecl {
   inherit version;
   pname = "apcu";
@@ -10,7 +10,7 @@ in buildPecl {
     owner = "krakjoe";
     repo = "apcu";
     rev = "v${version}";
-    sha256 = "sha256-L4a+/kWT95a1Km+FzFNiAaBw8enU6k4ZiCFRErjj9o8=";
+    sha256 = "sha256-UDKLLCCnYJj/lCD8ZkkDf2WYZMoIbcP75+0/IXo4vdQ=";
   };
 
   patches = lib.optionals (lib.versionAtLeast php.version "8.3") [
