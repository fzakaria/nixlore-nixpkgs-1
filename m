From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mbedtls: 3.5.1 -> 3.5.2
Date: Sun, 28 Jan 2024 12:41:42 +0000
Message-ID: <284506.patch.f9ecd8528a79@nixpkgs.nixlore.dev>
In-Reply-To: <284506@nixpkgs.nixlore.dev>
References: <284506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284506/commits/f9ecd8528a79549b2422d585921bba8c0e83cd4a
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Mbed-TLS/mbedtls/blob/v3.5.2/ChangeLog
Fixes CVE-2024-23170, CVE-2024-23775

(cherry picked from commit 2e8a499d308dd48e0b8f977796c244d644ad8ae6)
---
 pkgs/development/libraries/mbedtls/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/3.nix b/pkgs/development/libraries/mbedtls/3.nix
index fe463c43f91d..267349ac5d7b 100644
--- a/pkgs/development/libraries/mbedtls/3.nix
+++ b/pkgs/development/libraries/mbedtls/3.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 
 callPackage ./generic.nix {
-  version = "3.5.1";
-  hash = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
+  version = "3.5.2";
+  hash = "sha256-lVGmnSYccNmRS6vfF/fDiny5cYRPc/wJBpgciFLPUvM=";
 }
