From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php81Extensions.apcu: 5.1.22 -> 5.1.23
Date: Tue, 02 Jan 2024 12:44:59 +0000
Message-ID: <278271.patch.fae0f0ff9745@nixpkgs.nixlore.dev>
In-Reply-To: <278271@nixpkgs.nixlore.dev>
References: <278271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278271/commits/fae0f0ff9745e3de132fcd105244a1b0604d3a74
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ea4836f69ae2b8ba1b1980aa7f9584e9f30a234b)
---
 pkgs/development/php-packages/apcu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index 1c90d8abaff1..9aec7d660763 100644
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
 
   buildInputs = [ pcre2 ];
