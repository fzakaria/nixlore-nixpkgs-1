From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] ipopt: enable mumps on darwin
Date: Thu, 08 Aug 2024 21:55:00 +0000
Message-ID: <333314.patch.941d2bb59ec5@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314/commits/941d2bb59ec55596c993838ba9f45900086a88cc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/ipopt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/ipopt/default.nix b/pkgs/development/libraries/science/math/ipopt/default.nix
index 22879067a924..a3c61816d25c 100644
--- a/pkgs/development/libraries/science/math/ipopt/default.nix
+++ b/pkgs/development/libraries/science/math/ipopt/default.nix
@@ -6,7 +6,7 @@
 , lapack
 , gfortran
 , enableAMPL ? true, libamplsolver
-, enableMUMPS ? !stdenv.isDarwin, mumps, mpi
+, enableMUMPS ? true, mumps, mpi
 , enableSPRAL ? true, spral
 }:
 
