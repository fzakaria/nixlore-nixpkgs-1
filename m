From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openssl_3: 3.0.11 -> 3.0.12
Date: Tue, 24 Oct 2023 14:09:00 +0000
Message-ID: <263150.patch.97c9e3ab780b@nixpkgs.nixlore.dev>
In-Reply-To: <263150@nixpkgs.nixlore.dev>
References: <263150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263150/commits/97c9e3ab780b08c2804dc1a81f88f1887d200182
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openssl/openssl/blob/openssl-3.0.12/NEWS.md

Fixes: CVE-2023-5363
---
 pkgs/development/libraries/openssl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 9ae20a0e2e46..8eaa5ddc2eb1 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -256,8 +256,9 @@ in {
   };
 
   openssl_3 = common {
-    version = "3.0.11";
-    hash = "sha256-s0JdO7SiIY0Gl+tB9/wM3t4BbtGcpJ0Wi3jo2UeIf1U=";
+    version = "3.0.12";
+    hash = "sha256-+Tyejt3l6RZhGd4xdV/Ie0qjSGNmL2fd/LoU0La2m2E=";
+
     patches = [
       ./3.0/nix-ssl-cert-file.patch
 
@@ -280,6 +281,7 @@ in {
   openssl_3_1 = common {
     version = "3.1.3";
     hash = "sha256-8DFqLr2J5/I1KXZEVFhon4AwIJN4jEZmkvsqGIsurPY=";
+
     patches = [
       ./3.0/nix-ssl-cert-file.patch
 
