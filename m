From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bird: 2.16 -> 3.0.0
Date: Wed, 18 Dec 2024 12:31:04 +0000
Message-ID: <366136.patch.21af46ab9b29@nixpkgs.nixlore.dev>
In-Reply-To: <366136@nixpkgs.nixlore.dev>
References: <366136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366136/commits/21af46ab9b2953fba0f394eb062825ec4f3dafff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.nic.cz/labs/bird/-/blob/v3.0.0/NEWS
---
 pkgs/by-name/bi/bird/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bird/package.nix b/pkgs/by-name/bi/bird/package.nix
index 29aa83416ddc..dfdb8e0a8f1c 100644
--- a/pkgs/by-name/bi/bird/package.nix
+++ b/pkgs/by-name/bi/bird/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bird";
-  version = "2.16";
+  version = "3.0.0";
 
   src = fetchurl {
     url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
-    hash = "sha256-ZikRApOvbxcnlnEh1k+cjclO1hgcTvix3FHH/dZphxw=";
+    hash = "sha256-gTBECi4nO6ZFbfL7OstD2ny01Wb5SilKOlKhsRjyUSo=";
   };
 
   nativeBuildInputs = [
