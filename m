From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] petsc: inherit python3/python3Packages in petscPackages
Date: Tue, 06 May 2025 11:08:33 +0000
Message-ID: <404613.patch.77ce9519c327@nixpkgs.nixlore.dev>
In-Reply-To: <404613@nixpkgs.nixlore.dev>
References: <404613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404613/commits/77ce9519c32777831b7c8c82244727790a741029
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index e05d85d7f2a2..8f45a30a051a 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -78,6 +78,8 @@ let
   petscPackages = lib.makeScope newScope (self: {
     inherit
       mpi
+      python3
+      python3Packages
       # global override options
       mpiSupport
       fortranSupport
