From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] homebank: 5.8.3 -> 5.8.5
Date: Tue, 15 Oct 2024 09:47:06 +0000
Message-ID: <348746.patch.760006154a49@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/760006154a49dda2029851dee723fc4d341c9c39
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homebank/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
index ff5a4f5e86fb..74eafcc0ac37 100644
--- a/pkgs/by-name/ho/homebank/package.nix
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation rec {
   pname = "homebank";
-  version = "5.8.3";
+  version = "5.8.5";
   src = fetchurl {
     url =
       "https://www.gethomebank.org/public/sources/homebank-${version}.tar.gz";
-    hash = "sha256-5Ag9UjAdxT5R6cYV6VT7ktaVHqd0kzQoLCpfS5q5xMI=";
+    hash = "sha256-TrRFHleEA5VGjC1qP+TQFq2gun1Hyn8c7AQYwKEznpc=";
   };
 
   nativeBuildInputs = [ pkg-config wrapGAppsHook3 intltool ];
