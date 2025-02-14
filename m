From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrypt: 1.3.2 -> 1.3.3
Date: Fri, 14 Feb 2025 12:49:40 +0000
Message-ID: <382034.patch.0386c7f09685@nixpkgs.nixlore.dev>
In-Reply-To: <382034@nixpkgs.nixlore.dev>
References: <382034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382034/commits/0386c7f09685302372823b8a41b41cd65a61bd57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrypt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scrypt/package.nix b/pkgs/by-name/sc/scrypt/package.nix
index b4d46c2be725..e34984aa5c30 100644
--- a/pkgs/by-name/sc/scrypt/package.nix
+++ b/pkgs/by-name/sc/scrypt/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "scrypt";
-  version = "1.3.2";
+  version = "1.3.3";
 
   src = fetchurl {
     url = "https://www.tarsnap.com/scrypt/${pname}-${version}.tgz";
-    sha256 = "sha256-1jLBGTQgrG+uv5SC5l4z06VmTszWQ7CaUJ0h0cHym+I=";
+    sha256 = "sha256-HCcQUX6ZjqrC6X2xHwkuNxOeaYhrIaGyZh9k4TAhWuk=";
   };
 
   outputs = [
