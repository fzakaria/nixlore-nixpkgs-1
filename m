From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spiped: 1.6.2 -> 1.6.3
Date: Sun, 26 Jan 2025 12:42:47 +0000
Message-ID: <376954.patch.7672161a1d4e@nixpkgs.nixlore.dev>
In-Reply-To: <376954@nixpkgs.nixlore.dev>
References: <376954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376954/commits/7672161a1d4edd40b43174c1a5305f6a285d2a66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spiped/package.nix b/pkgs/by-name/sp/spiped/package.nix
index 021549e4f10e..e45caedb7c07 100644
--- a/pkgs/by-name/sp/spiped/package.nix
+++ b/pkgs/by-name/sp/spiped/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "spiped";
-  version = "1.6.2";
+  version = "1.6.3";
 
   src = fetchurl {
     url = "https://www.tarsnap.com/spiped/spiped-${version}.tgz";
-    hash = "sha256-BdRofRLRHX+YiNQ/PYDFQbdyHJhwONCF9xyRuwYgRWc=";
+    hash = "sha256-cMUwcNu7ENFEJ1Sur7AbCOyCkgPUECNkfb8aFDXuSmU=";
   };
 
   buildInputs = [ openssl ];
