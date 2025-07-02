From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssl_3: 3.0.16 -> 3.0.17
Date: Wed, 02 Jul 2025 09:40:48 +0000
Message-ID: <421735.patch.29b126a3704c@nixpkgs.nixlore.dev>
In-Reply-To: <421735@nixpkgs.nixlore.dev>
References: <421735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421735/commits/29b126a3704c207e63887ca8e9717b361bd61a6b
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes no CVEs
- Bugfixes only
- Upstream URL: no changes listed
- Commits Changes: https://github.com/openssl/openssl/compare/openssl-3.0.16...openssl-3.0.17

Signed-off-by: Markus Theil <theil.markus@gmail.com>
(cherry picked from commit 663f5373602470bd99c376f0381f0081e11a9665)
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 6cc06f2ed595..a4272dfd80b6 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -345,8 +345,8 @@ in
   };
 
   openssl_3 = common {
-    version = "3.0.16";
-    hash = "sha256-V+A8UP6rXTGxUq8rdk8QN5rs2O6S8WyYWYPOSpn374Y=";
+    version = "3.0.17";
+    hash = "sha256-39135OobV/86bb3msL3D8x21rJnn/dTq+eH7tuwtuM4=";
 
     patches = [
       ./3.0/nix-ssl-cert-file.patch
