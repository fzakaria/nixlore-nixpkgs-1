From: "Natsu Kagami" <nki@nkagami.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scala: 3.3.3 -> 3.3.4
Date: Tue, 21 Jan 2025 14:46:01 +0000
Message-ID: <375554.patch.04f9ef998455@nixpkgs.nixlore.dev>
In-Reply-To: <375554@nixpkgs.nixlore.dev>
References: <375554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375554/commits/04f9ef99845520f68392953959fd3b5dbcdb9ffe
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/bare.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
index 2588e3fd5aaf..51e156312e24 100644
--- a/pkgs/development/compilers/scala/bare.nix
+++ b/pkgs/development/compilers/scala/bare.nix
@@ -8,12 +8,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.3.3";
+  version = "3.3.4";
   pname = "scala-bare";
 
   src = fetchurl {
     url = "https://github.com/scala/scala3/releases/download/${finalAttrs.version}/scala3-${finalAttrs.version}.tar.gz";
-    hash = "sha256-61lAETEvqkEqr5pbDltFkh+Qvp+EnCDilXN9X67NFNE=";
+    hash = "sha256-/Q7KKe8fbEGHS2cR57ZRTx3Hw4fAh3QvuHP25yCWN3A=";
   };
 
   propagatedBuildInputs = [
