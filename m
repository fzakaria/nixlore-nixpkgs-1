From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl_3_4: 3.4.1 -> 3.4.2
Date: Wed, 02 Jul 2025 09:40:47 +0000
Message-ID: <421735.patch.5632f9d48f03@nixpkgs.nixlore.dev>
In-Reply-To: <421735@nixpkgs.nixlore.dev>
References: <421735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421735/commits/5632f9d48f03760fa15670d224a8547f2df0955a
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes no CVEs
- Bugfixes only
- Upstream URL: no changes listed
- Commits Changes (3.4.2): openssl/openssl@openssl-3.4.1...openssl-3.4.2

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 465f24ec2630..6cc06f2ed595 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -368,8 +368,8 @@ in
   };
 
   openssl_3_4 = common {
-    version = "3.4.1";
-    hash = "sha256-ACotazC1i/S+pGxDvdljZar42qbEKHgqpP7uBtoZffM=";
+    version = "3.4.2";
+    hash = "sha256-F7AkWfwovkFUcMzKrnQ080lsrBMGuGtSyDiGWA6Cg0w=";
 
     patches = [
       ./3.0/nix-ssl-cert-file.patch
