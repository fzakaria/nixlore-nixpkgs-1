From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commonsLogging: 1.3.4 -> 1.3.5
Date: Mon, 03 Mar 2025 12:48:52 +0000
Message-ID: <386709.patch.e71b875463bb@nixpkgs.nixlore.dev>
In-Reply-To: <386709@nixpkgs.nixlore.dev>
References: <386709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386709/commits/e71b875463bbf28713b37e0870f7cd7ffab32e53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commonsLogging/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commonsLogging/package.nix b/pkgs/by-name/co/commonsLogging/package.nix
index b9bbaacf5d43..e296d5ea0625 100644
--- a/pkgs/by-name/co/commonsLogging/package.nix
+++ b/pkgs/by-name/co/commonsLogging/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "commons-logging";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchurl {
     url = "mirror://apache/commons/logging/binaries/commons-logging-${version}-bin.tar.gz";
-    sha256 = "sha256-asHQ0i4bBICkRK2Hzfo7+/EmT9gX5jcv8KmFMz1qCGI=";
+    sha256 = "sha256-4s/DfNYp/CXSIAtUAUHC2GReQrmlhpN8tRwvpHmB2G0=";
   };
 
   installPhase = ''
