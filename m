From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio: 0.69.1 -> 0.70.1
Date: Sun, 04 Aug 2024 18:33:02 +0000
Message-ID: <332310.patch.d42da133b89a@nixpkgs.nixlore.dev>
In-Reply-To: <332310@nixpkgs.nixlore.dev>
References: <332310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332310/commits/d42da133b89a9b16c11cba390ce34917e6be361d
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index 1bc1d68a2970..835acfaf3056 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -31,11 +31,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "PortfolioPerformance";
-  version = "0.69.1";
+  version = "0.70.1";
 
   src = fetchurl {
     url = "https://github.com/buchen/portfolio/releases/download/${version}/PortfolioPerformance-${version}-linux.gtk.x86_64.tar.gz";
-    hash = "sha256-Q36pQkxFMwwb6qHZYqer/em6G4TlFmFwtFhB0YUsOlw=";
+    hash = "sha256-2L8bzIu8uKpibELOaqPXX0HJZLRPFqyvJbyMQcQtO2w=";
   };
 
   nativeBuildInputs = [
