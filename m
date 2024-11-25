From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openmolcas: unpin Boost
Date: Mon, 25 Nov 2024 16:58:03 +0000
Message-ID: <359050.patch.b841aedd883b@nixpkgs.nixlore.dev>
In-Reply-To: <359050@nixpkgs.nixlore.dev>
References: <359050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359050/commits/b841aedd883b875cd0dbb5265561b32422286b96
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openmolcas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openmolcas/package.nix b/pkgs/by-name/op/openmolcas/package.nix
index ed3f74e7656a..35d244cec9a0 100644
--- a/pkgs/by-name/op/openmolcas/package.nix
+++ b/pkgs/by-name/op/openmolcas/package.nix
@@ -14,7 +14,7 @@
   libxc,
   makeWrapper,
   gsl,
-  boost180,
+  boost,
   autoPatchelfHook,
   enableQcmaquis ? false,
   # Note that the CASPT2 module is broken with MPI
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
       armadillo
       libxc
       gsl.dev
-      boost180
+      boost
     ]
     ++ lib.optionals enableMpi [
       mpi
