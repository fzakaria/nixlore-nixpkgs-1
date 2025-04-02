From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exempi: 2.6.5 -> 2.6.6
Date: Wed, 02 Apr 2025 12:47:10 +0000
Message-ID: <395468.patch.9bdda69267d4@nixpkgs.nixlore.dev>
In-Reply-To: <395468@nixpkgs.nixlore.dev>
References: <395468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395468/commits/9bdda69267d4f0ab4c11f6ffca10771dd685ca91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exempi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exempi/package.nix b/pkgs/by-name/ex/exempi/package.nix
index 26b57d89e758..e77d06c48fb3 100644
--- a/pkgs/by-name/ex/exempi/package.nix
+++ b/pkgs/by-name/ex/exempi/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "exempi";
-  version = "2.6.5";
+  version = "2.6.6";
 
   src = fetchurl {
     url = "https://libopenraw.freedesktop.org/download/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-6fmj1Cv/c7XrD3fsIs0BY8PiGUnMQUrR8ZoEZd3kH/4=";
+    sha256 = "sha256-dRO35Cw72QpY132TjGDS6Hxo+BZG58uLEtcf4zQ5HG8=";
   };
 
   configureFlags =
