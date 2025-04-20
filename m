From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuchess: 6.2.9 -> 6.2.11
Date: Sun, 20 Apr 2025 00:48:30 +0000
Message-ID: <400209.patch.397812f2cb50@nixpkgs.nixlore.dev>
In-Reply-To: <400209@nixpkgs.nixlore.dev>
References: <400209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400209/commits/397812f2cb509e5442fa25e63b20cd8153bdd5be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuchess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnuchess/package.nix b/pkgs/by-name/gn/gnuchess/package.nix
index 8c140d6fc48e..69e0d4f07325 100644
--- a/pkgs/by-name/gn/gnuchess/package.nix
+++ b/pkgs/by-name/gn/gnuchess/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnuchess";
-  version = "6.2.9";
+  version = "6.2.11";
 
   src = fetchurl {
     url = "mirror://gnu/chess/gnuchess-${version}.tar.gz";
-    sha256 = "sha256-3fzCC911aQCpq2xCx9r5CiiTv38ZzjR0IM42uuvEGJA=";
+    sha256 = "sha256-2BFA7qXGnRSwz7Y4FtS0yeGPulH1Jn3lsVOfRok56b0=";
   };
 
   buildInputs = [
