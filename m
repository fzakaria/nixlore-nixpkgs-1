From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homebank: 5.9.2 -> 5.9.3
Date: Mon, 07 Jul 2025 12:49:48 +0000
Message-ID: <423192.patch.44d83014d408@nixpkgs.nixlore.dev>
In-Reply-To: <423192@nixpkgs.nixlore.dev>
References: <423192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423192/commits/44d83014d408c77d556d34471fef57632c0378e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebank/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
index 7b402cff2828..28d72b64dbeb 100644
--- a/pkgs/by-name/ho/homebank/package.nix
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -13,10 +13,10 @@
 
 stdenv.mkDerivation rec {
   pname = "homebank";
-  version = "5.9.2";
+  version = "5.9.3";
   src = fetchurl {
     url = "https://www.gethomebank.org/public/sources/homebank-${version}.tar.gz";
-    hash = "sha256-63WHr9yUuNx3s2pNvTSPTLwQ2M+757Mr++Yfocb6G8c=";
+    hash = "sha256-Kc1/dHCYmHqnwvLGV1c7GciaLkKfHaC9FG2KCLXBCUk=";
   };
 
   nativeBuildInputs = [
