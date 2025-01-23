From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-pages: 6.9.1 -> 6.10
Date: Thu, 23 Jan 2025 12:40:21 +0000
Message-ID: <376102.patch.afe70a3c6c16@nixpkgs.nixlore.dev>
In-Reply-To: <376102@nixpkgs.nixlore.dev>
References: <376102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376102/commits/afe70a3c6c162d122efd106912e55feb96800e38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 9154a4759420..5ca19a0c83d5 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "man-pages";
-  version = "6.9.1";
+  version = "6.10";
 
   src = fetchurl {
     url = "mirror://kernel/linux/docs/man-pages/${pname}-${version}.tar.xz";
-    hash = "sha256-4jy6wp8RC6Vx8NqFI+edNzaRRm7X8qMTAXIYF9NFML0=";
+    hash = "sha256-20lQOtTaB2M/ooASoniRXw8BeK1sMzRuWbetpzGSVwk=";
   };
 
   makeFlags = [
