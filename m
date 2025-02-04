From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cht-sh: 0-unstable-2024-12-31 -> 0-unstable-2025-07-29
Date: Tue, 04 Feb 2025 11:59:01 +0000
Message-ID: <379326.patch.d0060772fda7@nixpkgs.nixlore.dev>
In-Reply-To: <379326@nixpkgs.nixlore.dev>
References: <379326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379326/commits/d0060772fda710a649ec3a68b8d30c10617b238c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cht-sh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/cht-sh/package.nix b/pkgs/by-name/ch/cht-sh/package.nix
index 7c7828976d45..8fdc00dc1888 100644
--- a/pkgs/by-name/ch/cht-sh/package.nix
+++ b/pkgs/by-name/ch/cht-sh/package.nix
@@ -12,15 +12,15 @@
 
 stdenv.mkDerivation {
   pname = "cht.sh";
-  version = "0-unstable-2024-12-31";
+  version = "0-unstable-2025-07-29";
 
   nativeBuildInputs = [ makeWrapper ];
 
   src = fetchFromGitHub {
     owner = "chubin";
     repo = "cheat.sh";
-    rev = "045d15f074310028c0760b9ae61b96245c835325";
-    sha256 = "5Vsyd8z5qkPyDJVX41EFlMimRkRtjGFL+n+jnmONaVI=";
+    rev = "bae856b96329e205967c74b3803023cb2b655df9";
+    sha256 = "7k/9DLSO1D+1BvTlRZBHOvz++LMw1DcpOL5LIb7VUXw=";
   };
 
   # Fix ".cht.sh-wrapped" in the help message
