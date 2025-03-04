From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python313Packages.requests: don't depend on brotlicffi
Date: Tue, 04 Mar 2025 01:46:59 +0000
Message-ID: <386892.patch.35790737bb99@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/35790737bb997e43b176dc8fecef0b367a4343f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index 6ffe869c0a6a..cc80e5bb0de0 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  brotlicffi,
   buildPythonPackage,
   certifi,
   chardet,
@@ -37,7 +36,6 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    brotlicffi
     certifi
     charset-normalizer
     idna
