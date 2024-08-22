From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.ghidra-delinker-extension: 0.4.0 -> 0.5.0
Date: Thu, 22 Aug 2024 21:46:21 +0000
Message-ID: <336629.patch.521380e506fe@nixpkgs.nixlore.dev>
In-Reply-To: <336629@nixpkgs.nixlore.dev>
References: <336629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336629/commits/521380e506fe2190ad9e112548306a1f90d4e041
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra/extensions/ghidra-delinker-extension/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
index 4bddcd4d18a7..0a8cc8352354 100644
--- a/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-delinker-extension/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.4.0";
+  version = "0.5.0";
   self = ghidra.buildGhidraExtension {
     pname = "ghidra-delinker-extension";
     inherit version;
@@ -13,8 +13,8 @@ let
     src = fetchFromGitHub {
       owner = "boricj";
       repo = "ghidra-delinker-extension";
-      rev = "04338fd028bf8b5449ff3f5373635111140bbeda";
-      hash = "sha256-tfO92dnpfY13ZbvL36WzV/pC3xH/fbQDICNAF8D4fCI=";
+      rev = "v${version}";
+      hash = "sha256-y0afqqIsWN33b/zGsxJYn8O+R5IP4eD300CgzMymEA0=";
     };
 
     postPatch = ''
