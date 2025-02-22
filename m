From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mutt: 2.2.13 -> 2.2.14
Date: Sat, 22 Feb 2025 16:05:25 +0000
Message-ID: <384278.patch.4d16d62831fe@nixpkgs.nixlore.dev>
In-Reply-To: <384278@nixpkgs.nixlore.dev>
References: <384278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384278/commits/4d16d62831fefe4225e22fa35edaf706a28c9550
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.com/muttmua/mutt/-/blob/mutt-2-2-14-rel/UPDATING?ref_type=tags
---
 pkgs/by-name/mu/mutt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutt/package.nix b/pkgs/by-name/mu/mutt/package.nix
index 0c84b94a23bc..c6042f61d55f 100644
--- a/pkgs/by-name/mu/mutt/package.nix
+++ b/pkgs/by-name/mu/mutt/package.nix
@@ -30,7 +30,7 @@ assert gpgmeSupport -> sslSupport;
 
 stdenv.mkDerivation rec {
   pname = "mutt";
-  version = "2.2.13";
+  version = "2.2.14";
   outputs = [
     "out"
     "doc"
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://ftp.mutt.org/pub/mutt/${pname}-${version}.tar.gz";
-    hash = "sha256-6yP63cHMl9hnaT86Sp8wlJrZN2WtW2/a4nl6QAHFjvs=";
+    hash = "sha256-0WL7bUkeOvQ9b2L5Sbfmh7sMfCWE2lLJmpk1SiXeFO8=";
   };
 
   patches =
