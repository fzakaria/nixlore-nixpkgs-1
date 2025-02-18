From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liburcu: 0.15.0 -> 0.15.1
Date: Tue, 18 Feb 2025 23:37:42 +0000
Message-ID: <383198.patch.19a0bac21a4d@nixpkgs.nixlore.dev>
In-Reply-To: <383198@nixpkgs.nixlore.dev>
References: <383198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383198/commits/19a0bac21a4dcd545b2d0312b707254602cec8bd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://raw.githubusercontent.com/urcu/userspace-rcu/v0.15.1/ChangeLog
---
 pkgs/by-name/li/liburcu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liburcu/package.nix b/pkgs/by-name/li/liburcu/package.nix
index fd184de09667..c3e78a6fbb1a 100644
--- a/pkgs/by-name/li/liburcu/package.nix
+++ b/pkgs/by-name/li/liburcu/package.nix
@@ -6,12 +6,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "0.15.0";
+  version = "0.15.1";
   pname = "liburcu";
 
   src = fetchurl {
     url = "https://lttng.org/files/urcu/userspace-rcu-${version}.tar.bz2";
-    hash = "sha256-Ty2DmvZ5Ba05bW1TulZJtmET2QhA3LyJlB4NpkvM04w=";
+    hash = "sha256-mNZswS8sWIGHm5dvDFXRDTEUAVE74lTjvSjPOBH7UMg=";
   };
 
   outputs = [
