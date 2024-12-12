From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcmtk: 3.6.8 -> 3.6.9
Date: Thu, 12 Dec 2024 01:08:49 +0000
Message-ID: <364413.patch.dc56b284c606@nixpkgs.nixlore.dev>
In-Reply-To: <364413@nixpkgs.nixlore.dev>
References: <364413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364413/commits/dc56b284c60611de71d9aa580f9bd059686364a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcmtk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcmtk/package.nix b/pkgs/by-name/dc/dcmtk/package.nix
index c191ba70d489..3dea940a1582 100644
--- a/pkgs/by-name/dc/dcmtk/package.nix
+++ b/pkgs/by-name/dc/dcmtk/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation rec {
   pname = "dcmtk";
-  version = "3.6.8";
+  version = "3.6.9";
   src = fetchFromGitHub {
     owner = "DCMTK";
     repo = pname;
     rev = "DCMTK-${version}";
-    hash = "sha256-PQR9+xSlfBvogv0p6AL/yapelJpsYteA4T4lPkOIfLc=";
+    hash = "sha256-mdI/YqM38WhnCbsylIlmqLLWC5/QR+a8Wn9CNcN7KXU=";
   };
 
   nativeBuildInputs = [ cmake ];
