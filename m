From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleBluez: 0.7.3 -> 0.12.1
Date: Thu, 07 Nov 2024 16:44:59 +0000
Message-ID: <354266.patch.cf5e2d8d1dbe@nixpkgs.nixlore.dev>
In-Reply-To: <354266@nixpkgs.nixlore.dev>
References: <354266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354266/commits/cf5e2d8d1dbe00c00fc55279f16742edc535747a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleBluez/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpleBluez/package.nix b/pkgs/by-name/si/simpleBluez/package.nix
index 97ad1fe35b7d..bce769f1a3ce 100644
--- a/pkgs/by-name/si/simpleBluez/package.nix
+++ b/pkgs/by-name/si/simpleBluez/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "simpleBluez";
 
-  version = "0.7.3";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "OpenBluetoothToolbox";
     repo = "SimpleBLE";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CPBdPnBeQ0c3VjSX0Op6nCHF3w0MdXGULbk1aavr+LM=";
+    hash = "sha256-OYHFC6QTF1gX+LaA2vfvggmL4GwV19hs1/JMEX/1M44=";
   };
 
   outputs = [
