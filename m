From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniorb: 4.3.2 -> 4.3.3
Date: Tue, 01 Apr 2025 01:25:45 +0000
Message-ID: <395050.patch.ada756299d10@nixpkgs.nixlore.dev>
In-Reply-To: <395050@nixpkgs.nixlore.dev>
References: <395050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395050/commits/ada756299d10c13ef5025d34dac3eda1c0e665ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniorb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omniorb/package.nix b/pkgs/by-name/om/omniorb/package.nix
index 47a546781e34..574d758fcc58 100644
--- a/pkgs/by-name/om/omniorb/package.nix
+++ b/pkgs/by-name/om/omniorb/package.nix
@@ -9,11 +9,11 @@
 stdenv.mkDerivation rec {
 
   pname = "omniorb";
-  version = "4.3.2";
+  version = "4.3.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/omniorb/omniORB/omniORB-${version}/omniORB-${version}.tar.bz2";
-    hash = "sha256-HHRTMNAZBK/Xoe0KWJa5puU6waS4ZKSFA7k8fuy/H6g=";
+    hash = "sha256-rM0l4stwxOM+0iew2T6WaeOMRgGWN4h8dxOYhw7UXno=";
   };
 
   nativeBuildInputs = [ pkg-config ];
