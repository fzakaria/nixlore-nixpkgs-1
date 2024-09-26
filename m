From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hpcg: apply nixfmt
Date: Thu, 26 Sep 2024 19:30:00 +0000
Message-ID: <344718.patch.077fedc902d0@nixpkgs.nixlore.dev>
In-Reply-To: <344718@nixpkgs.nixlore.dev>
References: <344718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344718/commits/077fedc902d0bb0d64f27ed278faa598289025b8
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpcg/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hp/hpcg/package.nix b/pkgs/by-name/hp/hpcg/package.nix
index 705b095b1d80..7a02f5adad8f 100644
--- a/pkgs/by-name/hp/hpcg/package.nix
+++ b/pkgs/by-name/hp/hpcg/package.nix
@@ -1,4 +1,9 @@
-{ lib, stdenv, fetchurl, mpi } :
+{
+  lib,
+  stdenv,
+  fetchurl,
+  mpi,
+}:
 
 stdenv.mkDerivation rec {
   pname = "hpcg";
@@ -37,4 +42,3 @@ stdenv.mkDerivation rec {
     mainProgram = "xhpcg";
   };
 }
-
