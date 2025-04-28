From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix: 3.10.1 -> 3.10.2
Date: Mon, 28 Apr 2025 05:55:35 +0000
Message-ID: <402440.patch.a8d6fc288ff4@nixpkgs.nixlore.dev>
In-Reply-To: <402440@nixpkgs.nixlore.dev>
References: <402440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402440/commits/a8d6fc288ff42c7039cad98e9d43d2f8100385eb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://www.postfix.org/announcements/postfix-3.10.2.html
---
 pkgs/by-name/po/postfix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index bdac9ee5e202..03f555ec84a3 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -67,11 +67,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "postfix";
-  version = "3.10.1";
+  version = "3.10.2";
 
   src = fetchurl {
     url = "https://de.postfix.org/ftpmirror/official/postfix-${version}.tar.gz";
-    hash = "sha256-dYaNt6jtJSzToUwTo844Pd1CVjFgwCAn0GEgLuNnmb8=";
+    hash = "sha256-vMpWQTLUz1+cnONU2rndNe6OniGQCGRiPIFdrBa/vCc=";
   };
 
   nativeBuildInputs = [
