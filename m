From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] azure-sdk-for-cpp.core: 1.16.3 -> 1.16.5
Date: Thu, 10 Dec 2026 21:06:11 +0000
Message-ID: <600497.patch.4fb0ad6dd42a@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/4fb0ad6dd42a1256e25630a368665f447370d21a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210611.jcsJXD005o1ECUfezb5HN78VOBBkNJ7L0t49qNHSn9E@z>

1.16.4: https://github.com/Azure/azure-sdk-for-cpp/releases/tag/azure-core_1.16.4
1.16.5: https://github.com/Azure/azure-sdk-for-cpp/releases/tag/azure-core_1.16.5
---
 pkgs/development/libraries/azure-sdk-for-cpp/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
index d986815ceef3..5af680361043 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-core";
-  version = "1.16.3";
+  version = "1.16.5";
   outputs = [
     "out"
     "dev"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Azure";
     repo = "azure-sdk-for-cpp";
     tag = "azure-core_${finalAttrs.version}";
-    hash = "sha256-1OLyTwjfSunwvDMbMTNw0w8txhJxXthtAVeFf7abrIs=";
+    hash = "sha256-BlbK2pMQKT+kF/7Ecwu9VeC+uEhvrGfRuzR+OSttWrk=";
   };
   sourceRoot = "${finalAttrs.src.name}/sdk/core/azure-core";
 
