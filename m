From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] Bump to version 3.02
Date: Fri, 26 Apr 2024 21:49:01 +0000
Message-ID: <307074.patch.c762bd1a7c0d@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/c762bd1a7c0dac470d3a21227e335e1f12ef2e96
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temp-throttle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
index 5355d7e08431..9c1a3cd8181c 100644
--- a/pkgs/by-name/te/temp-throttle/package.nix
+++ b/pkgs/by-name/te/temp-throttle/package.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub }:
 
-let version = "3.01";
+let version = "3.02";
 in stdenv.mkDerivation {
   pname = "temp-throttle";
   inherit version;
@@ -8,7 +8,7 @@ in stdenv.mkDerivation {
     owner = "Sepero";
     repo = "temp-throttle";
     rev = "v${version}";
-    sha256 = "sha256-dprVBzjLbytCb6eo656XWjF0klMy3zej7FCI9fUYAmg=";
+    sha256 = "sha256-xy1Wh09FkiZAoYU1KwDeBR5q+rCUQIULejlWdmhi+2o=";
   };
   installPhase = ''
     runHook preInstall
