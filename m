From: "Anders Rytter Hansen" <andersr+github@rytter.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tradingview: 2.7.7 -> 2.8.1
Date: Wed, 10 Jul 2024 19:27:23 +0000
Message-ID: <326170.patch.c7524db0a8e6@nixpkgs.nixlore.dev>
In-Reply-To: <326170@nixpkgs.nixlore.dev>
References: <326170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326170/commits/c7524db0a8e619487cb164537cfa2bc550568fa8
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tradingview/package.nix | 6 +++---
 pkgs/by-name/tr/tradingview/update.sh   | 0
 2 files changed, 3 insertions(+), 3 deletions(-)
 mode change 100644 => 100755 pkgs/by-name/tr/tradingview/update.sh

diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index be05e2f5e8d3..3bfd80e3ac4f 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -22,12 +22,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tradingview";
-  version = "2.7.7";
-  revision = "53";
+  version = "2.8.1";
+  revision = "56";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/nJdITJ6ZJxdvfu8Ch7n5kH5P99ClzBYV_${finalAttrs.revision}.snap";
-    hash = "sha256-izASQXx/wTPKvPxWRh0csKsXoQlsFaOsLsNthepwW64=";
+    hash = "sha256-cl1c/ZRHBW6qHYaVD7BiC0CaZMsXOLGCF7lP+oBVnpk=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/tr/tradingview/update.sh b/pkgs/by-name/tr/tradingview/update.sh
old mode 100644
new mode 100755
