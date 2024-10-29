From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openmolcas: remove superflous cmakeFlag for openblas
Date: Tue, 29 Oct 2024 10:38:01 +0000
Message-ID: <352074.patch.00e7e7f70b49@nixpkgs.nixlore.dev>
In-Reply-To: <352074@nixpkgs.nixlore.dev>
References: <352074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352074/commits/00e7e7f70b49daec95b5259dacb0a499cff49fdb
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/openmolcas/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/openmolcas/default.nix b/pkgs/applications/science/chemistry/openmolcas/default.nix
index d67ecf21d7f1..2b17fb368364 100644
--- a/pkgs/applications/science/chemistry/openmolcas/default.nix
+++ b/pkgs/applications/science/chemistry/openmolcas/default.nix
@@ -101,7 +101,6 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DOPENMP=ON"
-    "-DLINALG=OpenBLAS"
     "-DTOOLS=ON"
     "-DHDF5=ON"
     "-DFDE=ON"
