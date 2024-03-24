From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: 3.2.0 -> 3.3.0
Date: Sun, 24 Mar 2024 16:01:30 +0000
Message-ID: <298669.patch.75b52b992bc3@nixpkgs.nixlore.dev>
In-Reply-To: <298669@nixpkgs.nixlore.dev>
References: <298669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298669/commits/75b52b992bc342b458ac5c0f09f8c0ab4f237a2d
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full release notes: https://botan.randombit.net/news.html#version-3-3-0-2024-02-20

Some highlights:
* Fix DoS with arbitrary length primes in ASN.1 encoding of ECC
* Add FrodoKEM for PQC
* Add Blake2s
* Fix potential side channels in Kyber
* TLS with raw public keys

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/development/libraries/botan/3.0.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/botan/3.0.nix b/pkgs/development/libraries/botan/3.0.nix
index 4c0eae63493a..68cde850f1e8 100644
--- a/pkgs/development/libraries/botan/3.0.nix
+++ b/pkgs/development/libraries/botan/3.0.nix
@@ -1,7 +1,7 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix (args // {
-  baseVersion = "3.2";
+  baseVersion = "3.3";
   revision = "0";
-  hash = "sha256-BJyEeDX89u86niBrM94F3TiZnDJeJHSCdypVmNnl7OM=";
+  hash = "sha256-No8R9CbxIFrtuenjI2ihZTXcEb1gNRBm5vZmTsNrhbk=";
 })
