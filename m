From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: 2.16.1 -> 3.0.1
Date: Wed, 05 Feb 2025 05:48:01 +0000
Message-ID: <379501.patch.f1c80c300ac5@nixpkgs.nixlore.dev>
In-Reply-To: <379501@nixpkgs.nixlore.dev>
References: <379501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379501/commits/f1c80c300ac5ddcd9f9ab575ec19c7c4792b6d10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bird/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird/package.nix b/pkgs/by-name/bi/bird/package.nix
index 238af5251a96..b0847c4e1e2f 100644
--- a/pkgs/by-name/bi/bird/package.nix
+++ b/pkgs/by-name/bi/bird/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bird";
-  version = "2.16.1";
+  version = "3.0.1";
 
   src = fetchurl {
     url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
-    hash = "sha256-9uWcvMrKYmaK6gIGhyS9QnuexEnH4PD8VoFQOYjHNbQ=";
+    hash = "sha256-iGhAPKqE4lVLtuYK2+fGV+e7fErEGRDjmPNeI2upD6E=";
   };
 
   nativeBuildInputs = [
