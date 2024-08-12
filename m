From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ceph-csi: nixfmt format
Date: Mon, 12 Aug 2024 20:09:30 +0000
Message-ID: <334221.patch.861d2d667fd7@nixpkgs.nixlore.dev>
In-Reply-To: <334221@nixpkgs.nixlore.dev>
References: <334221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334221/commits/861d2d667fd725e2b673732cd4df6aa76dda4e52
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph-csi/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/ceph-csi/package.nix b/pkgs/by-name/ce/ceph-csi/package.nix
index 3539e6f043a4..6c45b0aa2435 100644
--- a/pkgs/by-name/ce/ceph-csi/package.nix
+++ b/pkgs/by-name/ce/ceph-csi/package.nix
@@ -1,4 +1,10 @@
-{ ceph, fetchFromGitHub, go, lib, stdenv }:
+{
+  ceph,
+  fetchFromGitHub,
+  go,
+  lib,
+  stdenv,
+}:
 
 stdenv.mkDerivation rec {
   pname = "ceph-csi";
@@ -36,6 +42,9 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     mainProgram = "cephcsi";
     maintainers = with lib.maintainers; [ johanot ];
-    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 }
