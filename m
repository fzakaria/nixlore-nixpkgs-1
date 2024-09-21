From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] saga: 9.5.1 -> 9.6.0
Date: Sat, 21 Sep 2024 13:48:41 +0000
Message-ID: <343504.patch.09d41c9dbbb3@nixpkgs.nixlore.dev>
In-Reply-To: <343504@nixpkgs.nixlore.dev>
References: <343504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343504/commits/09d41c9dbbb3273dd8e0fc51031e3f12c3bab9df
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index ee6806db3b57..e7642e042515 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -34,11 +34,11 @@
 
 stdenv.mkDerivation rec {
   pname = "saga";
-  version = "9.5.1";
+  version = "9.6.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${version}.tar.gz";
-    hash = "sha256-6rdtEpHxbSqJDWf7+jRx0IAS3tCQ5NioqskTVkhpSQo=";
+    hash = "sha256-M4228GDo9jIVJMfl61n7cgTAmBYZrmHdXb+mD40vWqY";
   };
 
   sourceRoot = "saga-${version}/saga-gis";
