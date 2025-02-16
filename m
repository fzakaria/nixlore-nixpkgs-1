From: "Sam Willcocks" <sam@wlcx.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oils-for-unix: 0.26.0 -> 0.27.0
Date: Sun, 16 Feb 2025 22:49:45 +0000
Message-ID: <382680.patch.09ae185d5bda@nixpkgs.nixlore.dev>
In-Reply-To: <382680@nixpkgs.nixlore.dev>
References: <382680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382680/commits/09ae185d5bdaf3a98fcbfd82dc5e81bdd56d0c79
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oi/oils-for-unix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oi/oils-for-unix/package.nix b/pkgs/by-name/oi/oils-for-unix/package.nix
index e4833e6b6550..34fc4111db46 100644
--- a/pkgs/by-name/oi/oils-for-unix/package.nix
+++ b/pkgs/by-name/oi/oils-for-unix/package.nix
@@ -18,11 +18,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "oils-for-unix";
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchurl {
-    url = "https://www.oils.pub/download/oils-for-unix-${version}.tar.gz";
-    hash = "sha256-K1spWld6J2OBQgO0o0iAygMGeinuuAr0hXtgkjFNbu0=";
+    url = "https://oils.pub/download/oils-for-unix-${version}.tar.gz";
+    hash = "sha256-q1ORYt/8FpT9WuicAOQFzF97c2YBWexbJpvt6mMd8X0=";
   };
 
   postPatch = ''
