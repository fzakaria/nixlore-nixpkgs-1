From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls_2: 2.28.9 -> 2.28.10
Date: Fri, 06 Jun 2025 21:18:52 +0000
Message-ID: <414588.patch.77b2b4ba30ce@nixpkgs.nixlore.dev>
In-Reply-To: <414588@nixpkgs.nixlore.dev>
References: <414588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414588/commits/77b2b4ba30ce644f736aca0ece9b8297afd69196
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit ec2b95cf8654a8c1f531f22626a7ffd7a59555e1)
---
 pkgs/development/libraries/mbedtls/2.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/2.nix b/pkgs/development/libraries/mbedtls/2.nix
index 8c20144c0f63..31105350e6cb 100644
--- a/pkgs/development/libraries/mbedtls/2.nix
+++ b/pkgs/development/libraries/mbedtls/2.nix
@@ -1,15 +1,6 @@
 { callPackage, fetchpatch }:
 
 callPackage ./generic.nix {
-  version = "2.28.9";
-  hash = "sha256-/Bm05CvS9t7WSh4qoMconCaD7frlmA/H9YDyJOuGuFE=";
-  patches = [
-    # https://github.com/Mbed-TLS/mbedtls/pull/9529
-    # switch args to calloc in test macro to fix build with gcc-14
-    (fetchpatch {
-      name = "gcc-14-fixes.patch";
-      url = "https://github.com/Mbed-TLS/mbedtls/commit/990a88cd53d40ff42481a2c200b05f656507f326.patch";
-      hash = "sha256-Ki8xjm4tbzLZGNUr4hRbf+dlp05ejvl44ddroWJZY4w=";
-    })
-  ];
+  version = "2.28.10";
+  hash = "sha256-09XWds45TFH7GORrju8pVQQQQomU8MlFAq1jJXrLW0s=";
 }
