From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] petsc: add qbisi as maintainer
Date: Sat, 15 Mar 2025 04:29:31 +0000
Message-ID: <390013.patch.41c9a5def52e@nixpkgs.nixlore.dev>
In-Reply-To: <390013@nixpkgs.nixlore.dev>
References: <390013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390013/commits/41c9a5def52e34185c9fe82da6cbcf7c956b3e14
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 7ef8de6b4674..c3a642e0656c 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -185,6 +185,9 @@ stdenv.mkDerivation rec {
     description = "Portable Extensible Toolkit for Scientific computation";
     homepage = "https://petsc.org/release/";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ cburstedde ];
+    maintainers = with maintainers; [
+      cburstedde
+      qbisi
+    ];
   };
 }
