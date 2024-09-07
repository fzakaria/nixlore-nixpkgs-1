From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbedtls_2: 2.28.8 -> 2.28.9
Date: Sat, 07 Sep 2024 00:40:55 +0000
Message-ID: <340227.patch.bf24ba2812a6@nixpkgs.nixlore.dev>
In-Reply-To: <340227@nixpkgs.nixlore.dev>
References: <340227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340227/commits/bf24ba2812a6a2961cdd77abb66edfd1530aed13
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Mbed-TLS/mbedtls/releases/tag/mbedtls-2.28.9
Fixes CVE-2024-45157

(cherry picked from commit a1452a97701fb582019c72a8c213b6cc12c0e5dd)
---
 pkgs/development/libraries/mbedtls/2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/2.nix b/pkgs/development/libraries/mbedtls/2.nix
index 42fb6edae78f..1d0291552713 100644
--- a/pkgs/development/libraries/mbedtls/2.nix
+++ b/pkgs/development/libraries/mbedtls/2.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "2.28.8";
-  hash = "sha256-A1DYZrvJ8SRujroVwqPfcTOSgLnT5xRat/RVdq2fL/o=";
+  version = "2.28.9";
+  hash = "sha256-/Bm05CvS9t7WSh4qoMconCaD7frlmA/H9YDyJOuGuFE=";
 }
