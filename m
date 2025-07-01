From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdivecomputer: 0.8.0 -> 0.9.0
Date: Tue, 01 Jul 2025 03:38:24 +0000
Message-ID: <421380.patch.5278b11b297f@nixpkgs.nixlore.dev>
In-Reply-To: <421380@nixpkgs.nixlore.dev>
References: <421380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421380/commits/5278b11b297f6bac41f43e64166b8760e567d3ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdivecomputer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdivecomputer/package.nix b/pkgs/by-name/li/libdivecomputer/package.nix
index e81111f4a800..fa599d076b7f 100644
--- a/pkgs/by-name/li/libdivecomputer/package.nix
+++ b/pkgs/by-name/li/libdivecomputer/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libdivecomputer";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchurl {
     url = "https://www.libdivecomputer.org/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-J17M55I2RO1YH6q53LTxpprSUbzrByHE5fhftjFheg4=";
+    sha256 = "sha256-p7gLkIOiETpDKA7ntR1I1m6lp3n8P+5X33xFHaAlHGU=";
   };
 
   enableParallelBuilding = true;
