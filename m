From: "Matthieu Daniel-Thomas" <matthieu.daniel-thomas@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlclient: 4.17.0-3543 -> 4.18.0-3768
Date: Wed, 08 Jan 2025 09:51:41 +0000
Message-ID: <372086.patch.4218d272b85b@nixpkgs.nixlore.dev>
In-Reply-To: <372086@nixpkgs.nixlore.dev>
References: <372086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372086/commits/4218d272b85b10d13f4fb78caa3e6ecf3b2b91da
X-GitHub-Login: Rider128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
index 04dc61b4e703..36bfa0d2e956 100644
--- a/pkgs/by-name/tl/tlclient/package.nix
+++ b/pkgs/by-name/tl/tlclient/package.nix
@@ -12,8 +12,8 @@
 stdenv.mkDerivation (
   finalAttrs:
   let
-    version = "4.17.0";
-    buildNum = "3543";
+    version = "4.18.0";
+    buildNum = "3768";
   in
   {
     pname = "tlclient";
@@ -21,7 +21,7 @@ stdenv.mkDerivation (
 
     src = fetchurl {
       url = "https://www.cendio.com/downloads/clients/tl-${finalAttrs.version}-client-linux-dynamic-x86_64.tar.gz";
-      hash = "sha256-7pl97xGNFwSDpWMpBvkz/bfMsWquVsJVGB+feWJvRQY=";
+      hash = "sha256-fTezGhn0UESEQRPrHYVZNcplV48wb5X/xqplIfLRLAA=";
     };
 
     nativeBuildInputs = [
