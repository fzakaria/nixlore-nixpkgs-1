From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fixing coqPackages_8_19.coq-elpi
Date: Mon, 14 Oct 2024 11:42:06 +0000
Message-ID: <348516.patch.1932f502892d@nixpkgs.nixlore.dev>
In-Reply-To: <348516@nixpkgs.nixlore.dev>
References: <348516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348516/commits/1932f502892d03e7b4a2373606b63c923c249e28
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was missing the elpi version
---
 pkgs/development/coq-modules/coq-elpi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index c9db564c1941..eacafcbe3809 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -10,6 +10,7 @@ let
     { case = "8.16"; out = { version = "1.17.0"; };}
     { case = "8.17"; out = { version = "1.17.0"; };}
     { case = "8.18"; out = { version = "1.18.1"; };}
+    { case = "8.19"; out = { version = "1.18.1"; };}
     { case = "8.20"; out = { version = "1.19.2"; };}
   ] {} );
 in (mkCoqDerivation {
