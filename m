From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openssL_3_1: 3.1.3 -> 3.1.4
Date: Tue, 24 Oct 2023 14:09:01 +0000
Message-ID: <263150.patch.eb016c821acf@nixpkgs.nixlore.dev>
In-Reply-To: <263150@nixpkgs.nixlore.dev>
References: <263150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263150/commits/eb016c821acf6f2ffed30dc686691a7c6b0450d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openssl/openssl/blob/openssl-3.1.4/NEWS.md

Fixes: CVE-2023-5363
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8eaa5ddc2eb1..efc2f480f3ff 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -279,8 +279,8 @@ in {
   };
 
   openssl_3_1 = common {
-    version = "3.1.3";
-    hash = "sha256-8DFqLr2J5/I1KXZEVFhon4AwIJN4jEZmkvsqGIsurPY=";
+    version = "3.1.4";
+    hash = "sha256-hAr1Nmq5tSK95SWCa+PvD7Cvgcap69hMqmAP6hcx7uM=";
 
     patches = [
       ./3.0/nix-ssl-cert-file.patch
