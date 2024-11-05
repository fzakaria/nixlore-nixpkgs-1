From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] invoiceplane: nixfmt
Date: Tue, 05 Nov 2024 09:42:50 +0000
Message-ID: <353783.patch.449c9e769584@nixpkgs.nixlore.dev>
In-Reply-To: <353783@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783/commits/449c9e769584f4535468c7a6fbabd004b256a2d4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invoiceplane/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
index ade13a137574..c1127718ce33 100644
--- a/pkgs/by-name/in/invoiceplane/package.nix
+++ b/pkgs/by-name/in/invoiceplane/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchurl, unzip, nixosTests }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+  nixosTests,
+}:
 
 stdenv.mkDerivation rec {
   pname = "invoiceplane";
