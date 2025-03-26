From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: 4.98.1 -> 4.98.2
Date: Wed, 26 Mar 2025 19:01:32 +0000
Message-ID: <393462.patch.ed93ebbfa6e4@nixpkgs.nixlore.dev>
In-Reply-To: <393462@nixpkgs.nixlore.dev>
References: <393462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393462/commits/ed93ebbfa6e45b8edc274f3bcb69c968941b27a7
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

References:

    https://exim.org/static/doc/security/CVE-2025-30232.txt
    https://www.openwall.com/lists/oss-security/2025/03/26/1
---
 pkgs/by-name/ex/exim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index 8fe6d1ea5425..5bfb1b2b1ae8 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "exim";
-  version = "4.98.1";
+  version = "4.98.2";
 
   src = fetchurl {
     url = "https://ftp.exim.org/pub/exim/exim4/${pname}-${version}.tar.xz";
-    hash = "sha256-2Fi3WtLMa/cckHG6JqVbPqmt0mYHvYMt88tU+CIhws4=";
+    hash = "sha256-iLjopnwdtswLHRSBYao25mL0yi/vJdW282lNSQ5C3K4=";
   };
 
   enableParallelBuilding = true;
