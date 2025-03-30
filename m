From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atop: 2.11.0 -> 2.11.1
Date: Sun, 30 Mar 2025 11:57:09 +0000
Message-ID: <394586.patch.b5da3af8b896@nixpkgs.nixlore.dev>
In-Reply-To: <394586@nixpkgs.nixlore.dev>
References: <394586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394586/commits/b5da3af8b8962d26585446da92f93c157b3f525e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-31160.

https://github.com/Atoptool/atop/releases/tag/v2.11.1
(cherry picked from commit 77eaf76e6ac5b8783c809559b4f3e8195b5c4b70)
---
 pkgs/by-name/at/atop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/at/atop/package.nix b/pkgs/by-name/at/atop/package.nix
index 48689757a203..1a8c7d512759 100644
--- a/pkgs/by-name/at/atop/package.nix
+++ b/pkgs/by-name/at/atop/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "atop";
-  version = "2.11.0";
+  version = "2.11.1";
 
   src = fetchurl {
     url = "https://www.atoptool.nl/download/atop-${version}.tar.gz";
-    hash = "sha256-m5TGZmAu//e/QC7M5wbDR/OMOctjSY+dOWJoYeVkbiA=";
+    hash = "sha256-d2UPefnjiLb1Zm3BE4SYlFdaKbtN4huM1Ydnv4qQUVQ=";
   };
 
   nativeBuildInputs = lib.optionals withAtopgpu [
